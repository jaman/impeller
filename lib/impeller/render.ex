defmodule Impeller.Render do
  @moduledoc """
  EEVEE and Cycles render configuration, still/keyframe preview rendering,
  frame-range rendering, and parallel chunked rendering across `Impeller.Pool`.
  """

  alias Impeller.{Error, Pool, Scene, Transaction}

  @doc """
  Configures `BLENDER_EEVEE` render settings on the active scene.

  Options:
  - `:width` — pixels (default `1920`)
  - `:height` — pixels (default `1080`)
  - `:resolution_percentage` — `1..100` (default `100`)
  - `:samples` — EEVEE TAA render samples (default `32`)
  - `:use_raytracing` — enable EEVEE screen-space/raytraced GI & reflections (default `true`)
  - `:use_motion_blur` — enable shutter motion blur (default `true`)
  - `:motion_blur_shutter` — shutter fraction `0.0..1.0` (default `0.5`)
  - `:film_transparent` — transparent alpha background (default `false`)
  - `:file_format` — `"PNG"` (default) or `"JPEG"`
  - `:color_mode` — `"RGB"` (default) or `"RGBA"`
  """
  @spec configure_eevee(GenServer.server(), keyword()) :: {:ok, term()} | {:error, Error.t()}
  def configure_eevee(session, opts \\ []) do
    {tx_opts, render_opts} = Keyword.split(opts, [:undo, :timeout])

    Impeller.transaction(session, tx_opts, fn tx ->
      tx_configure_eevee(tx, render_opts)
    end)
  end

  @doc """
  Appends EEVEE render configuration steps to `tx`.
  """
  @spec tx_configure_eevee(Transaction.t(), keyword()) :: Transaction.t()
  def tx_configure_eevee(%Transaction{} = tx, opts \\ []) do
    {tx, bpy} = Transaction.ensure_bpy(tx)
    width = Keyword.get(opts, :width, 1920)
    height = Keyword.get(opts, :height, 1080)
    pct = Keyword.get(opts, :resolution_percentage, 100)
    samples = Keyword.get(opts, :samples, 32)
    raytracing? = Keyword.get(opts, :use_raytracing, true)
    motion_blur? = Keyword.get(opts, :use_motion_blur, true)
    shutter = Keyword.get(opts, :motion_blur_shutter, 0.5) * 1.0
    transparent? = Keyword.get(opts, :film_transparent, false)
    file_format = Keyword.get(opts, :file_format, "PNG")
    color_mode = Keyword.get(opts, :color_mode, "RGB")

    tx
    |> Transaction.get_path(bpy, [:context, :scene], as: :r_scene)
    |> Transaction.getattr(:r_scene, :render, as: :r_cfg)
    |> Transaction.set_attrs(:r_cfg,
      engine: "BLENDER_EEVEE",
      resolution_x: width,
      resolution_y: height,
      resolution_percentage: pct,
      film_transparent: transparent?,
      use_motion_blur: motion_blur?,
      motion_blur_shutter: shutter
    )
    |> Transaction.getattr(:r_cfg, :image_settings)
    |> Transaction.set_attrs(:last, file_format: file_format, color_mode: color_mode)
    |> Transaction.getattr(:r_scene, :eevee)
    |> Transaction.set_attrs(:last,
      taa_render_samples: samples,
      use_raytracing: raytracing?
    )
  end

  @doc """
  Renders a single frame `frame` to `filepath` and returns `{:ok, filepath}`.

  Options:
  - `:timeout` — render timeout in ms (default `120_000`)
  """
  @spec render_still(GenServer.server(), integer(), String.t(), keyword()) ::
          {:ok, String.t()} | {:error, Error.t()}
  def render_still(session, frame, filepath, opts \\ [])
      when is_integer(frame) and is_binary(filepath) do
    expanded = Path.expand(filepath)
    File.mkdir_p!(Path.dirname(expanded))
    timeout = Keyword.get(opts, :timeout, 120_000)

    res =
      Impeller.transaction(session, [timeout: timeout], fn tx ->
        {tx, bpy} = Transaction.ensure_bpy(tx)

        tx
        |> Transaction.get_path(bpy, [:context, :scene], as: :st_scene)
        |> Transaction.call_method(:st_scene, :frame_set, [frame])
        |> Transaction.getattr(:st_scene, :render)
        |> Transaction.setattr(:last, :filepath, expanded)
        |> Transaction.op(:render, :render, write_still: true)
      end)

    case res do
      {:ok, _} -> {:ok, expanded}
      {:error, _} = err -> err
    end
  end

  @doc """
  Renders a cherry-picked list of `frames` (e.g., `[1, 180, 540, 900, 1440, 1750]`)
  into `output_dir` as `frame_0001.png`, optionally overriding `:resolution_percentage`
  and `:samples` for fast visual previews.

  Options:
  - `:resolution_percentage` — optional draft override (e.g., `50`)
  - `:samples` — optional draft sample override (e.g., `8`)
  - `:prefix` — filename prefix (default `"frame_"`)
  - `:timeout` — per-frame timeout in ms (default `120_000`)
  - `:on_frame` — optional `fn frame, path, index, total -> :ok end` progress callback
  """
  @spec render_frames(GenServer.server(), [integer()], String.t(), keyword()) ::
          {:ok, [{integer(), String.t()}]} | {:error, Error.t()}
  def render_frames(session, frames, output_dir, opts \\ [])
      when is_list(frames) and is_binary(output_dir) do
    expanded_dir = Path.expand(output_dir)
    File.mkdir_p!(expanded_dir)

    ctx = %{
      dir: expanded_dir,
      prefix: Keyword.get(opts, :prefix, "frame_"),
      timeout: Keyword.get(opts, :timeout, 120_000),
      on_frame: Keyword.get(opts, :on_frame),
      total: length(frames)
    }

    with :ok <- maybe_apply_overrides(session, opts) do
      render_frame_list(session, frames, ctx)
    end
  end

  defp render_frame_list(session, frames, ctx) do
    frames
    |> Enum.with_index(1)
    |> Enum.reduce_while({:ok, []}, fn {frame, idx}, {:ok, acc} ->
      render_one_frame(session, frame, idx, ctx, acc)
    end)
    |> reverse_ok()
  end

  defp render_one_frame(session, frame, idx, ctx, acc) do
    filename = "#{ctx.prefix}#{String.pad_leading(Integer.to_string(frame), 4, "0")}.png"
    path = Path.join(ctx.dir, filename)

    case render_still(session, frame, path, timeout: ctx.timeout) do
      {:ok, rendered} ->
        if is_function(ctx.on_frame, 4), do: ctx.on_frame.(frame, rendered, idx, ctx.total)
        {:cont, {:ok, [{frame, rendered} | acc]}}

      {:error, _} = err ->
        {:halt, err}
    end
  end

  defp reverse_ok({:ok, list}), do: {:ok, Enum.reverse(list)}
  defp reverse_ok({:error, _} = err), do: err

  @doc """
  Renders every frame in `start_frame..end_frame` sequentially on `session`.
  """
  @spec render_range(GenServer.server(), integer(), integer(), String.t(), keyword()) ::
          {:ok, [{integer(), String.t()}]} | {:error, Error.t()}
  def render_range(session, start_frame, end_frame, output_dir, opts \\ [])
      when is_integer(start_frame) and is_integer(end_frame) and start_frame <= end_frame do
    frames = Enum.to_list(start_frame..end_frame)
    render_frames(session, frames, output_dir, opts)
  end

  @doc """
  Renders `frames` in parallel across an `Impeller.Pool` by opening `blend_path`
  in each worker and rendering contiguous chunks concurrently.

  Options:
  - `:chunks` — number of parallel chunks (default `4`)
  - `:prefix` — filename prefix (default `"frame_"`)
  - `:resolution_percentage` — optional draft override
  - `:samples` — optional sample override
  - `:timeout` — per-frame timeout in ms (default `120_000`)
  - `:on_frame` — optional `fn frame, path, done_count, total -> :ok end` callback
  """
  @spec render_parallel(GenServer.server(), String.t(), [integer()], String.t(), keyword()) ::
          {:ok, [{integer(), String.t()}]} | {:error, term()}
  def render_parallel(pool, blend_path, frames, output_dir, opts \\ [])
      when is_binary(blend_path) and is_list(frames) and is_binary(output_dir) do
    expanded_blend = Path.expand(blend_path)
    expanded_dir = Path.expand(output_dir)
    File.mkdir_p!(expanded_dir)
    total = length(frames)
    chunks = max(Keyword.get(opts, :chunks, 4), 1)
    chunk_size = max(ceil(total / chunks), 1)
    counter = :atomics.new(1, signed: false)
    on_frame = Keyword.get(opts, :on_frame)

    worker_opts =
      opts
      |> Keyword.take([:prefix, :resolution_percentage, :samples, :timeout])
      |> Keyword.put(:on_frame, fn frame, path, _i, _t ->
        done = :atomics.add_get(counter, 1, 1)
        if is_function(on_frame, 4), do: on_frame.(frame, path, done, total)
      end)

    frames
    |> Enum.chunk_every(chunk_size)
    |> Task.async_stream(
      &render_chunk(pool, expanded_blend, &1, expanded_dir, worker_opts),
      max_concurrency: chunks,
      timeout: :infinity
    )
    |> collect_parallel_results()
  end

  defp render_chunk(pool, blend_path, chunk, output_dir, worker_opts) do
    Pool.run(
      pool,
      fn session ->
        with {:ok, _} <- Scene.open_blend(session, blend_path) do
          render_frames(session, chunk, output_dir, worker_opts)
        end
      end,
      :infinity
    )
  end

  defp maybe_apply_overrides(session, opts) do
    pct = Keyword.get(opts, :resolution_percentage)
    samples = Keyword.get(opts, :samples)

    if is_nil(pct) and is_nil(samples) do
      :ok
    else
      apply_render_overrides(session, pct, samples)
    end
  end

  defp apply_render_overrides(session, pct, samples) do
    res =
      Impeller.transaction(session, [], fn tx ->
        {tx, bpy} = Transaction.ensure_bpy(tx)

        tx
        |> Transaction.get_path(bpy, [:context, :scene], as: :ov_scene)
        |> maybe_set_res_pct(pct)
        |> maybe_set_samples(samples)
      end)

    case res do
      {:ok, _} -> :ok
      {:error, _} = err -> err
    end
  end

  defp maybe_set_res_pct(tx, pct) when is_integer(pct) do
    tx
    |> Transaction.getattr(:ov_scene, :render)
    |> Transaction.setattr(:last, :resolution_percentage, pct)
  end

  defp maybe_set_res_pct(tx, _), do: tx

  defp maybe_set_samples(tx, samples) when is_integer(samples) do
    tx
    |> Transaction.getattr(:ov_scene, :eevee)
    |> Transaction.setattr(:last, :taa_render_samples, samples)
  end

  defp maybe_set_samples(tx, _), do: tx

  defp collect_parallel_results(stream) do
    stream
    |> Enum.reduce_while({:ok, []}, fn
      {:ok, {:ok, chunk_frames}}, {:ok, acc} ->
        {:cont, {:ok, acc ++ chunk_frames}}

      {:ok, {:error, reason}}, _acc ->
        {:halt, {:error, reason}}

      {:exit, reason}, _acc ->
        {:halt, {:error, reason}}
    end)
    |> case do
      {:ok, list} -> {:ok, Enum.sort_by(list, &elem(&1, 0))}
      {:error, _} = err -> err
    end
  end
end
