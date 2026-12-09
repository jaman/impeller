defmodule Impeller.Sandbox do
  @moduledoc """
  Filesystem path jailing and workspace identifier validation for sandboxed
  Blender sessions and `Impeller.Workspace` directories.

  Use `validate_workspace_id/1` before constructing per-workspace directory names
  and `resolve_path/2` before passing any user-supplied file path to Blender
  import, export, or `.blend` operators.

  ## Examples

      iex> Impeller.Sandbox.validate_workspace_id("studio-project_01")
      {:ok, "studio-project_01"}

      iex> {:error, err} = Impeller.Sandbox.validate_workspace_id("../etc")
      iex> err.kind
      :security_violation
  """

  alias Impeller.Error

  @workspace_id_pattern ~r/\A[a-zA-Z0-9][a-zA-Z0-9_-]{0,63}\z/

  @doc """
  Validates a workspace identifier so it is safe as a single directory name.
  """
  @spec validate_workspace_id(String.t()) :: {:ok, String.t()} | {:error, Error.t()}
  def validate_workspace_id(id) when is_binary(id) do
    if Regex.match?(@workspace_id_pattern, id) do
      {:ok, id}
    else
      {:error,
       %Error{
         kind: :security_violation,
         message: "invalid workspace id #{inspect(id)}: must match [a-zA-Z0-9][a-zA-Z0-9_-]{0,63}"
       }}
    end
  end

  def validate_workspace_id(other) do
    {:error,
     %Error{
       kind: :security_violation,
       message: "workspace id must be a string, got: #{inspect(other)}"
     }}
  end

  @doc """
  Resolves `input_path` strictly inside `workspace_dir`, following symlinks on
  existing parent directories and rejecting path traversal or symlink escapes.
  """
  @spec resolve_path(String.t(), String.t()) :: {:ok, String.t()} | {:error, Error.t()}
  def resolve_path(workspace_dir, input_path)
      when is_binary(workspace_dir) and is_binary(input_path) do
    with :ok <- validate_non_empty_no_null(input_path),
         {:ok, canonical_root} <- canonicalize_existing_dir(workspace_dir),
         {:ok, candidate} <- build_candidate(canonical_root, input_path),
         {:ok, resolved} <- resolve_with_symlinks(candidate),
         :ok <- assert_within_root(resolved, canonical_root, input_path) do
      {:ok, resolved}
    end
  end

  defp validate_non_empty_no_null("") do
    {:error, %Error{kind: :security_violation, message: "empty file path denied"}}
  end

  defp validate_non_empty_no_null(path) do
    if String.contains?(path, <<0>>) do
      {:error, %Error{kind: :security_violation, message: "null byte in path denied"}}
    else
      :ok
    end
  end

  defp canonicalize_existing_dir(dir) do
    expanded = Path.expand(dir)

    case File.mkdir_p(expanded) do
      :ok ->
        {:ok, realpath_prefix(expanded)}

      {:error, reason} ->
        {:error,
         %Error{kind: :internal_error, message: "workspace dir error: #{inspect(reason)}"}}
    end
  end

  defp build_candidate(canonical_root, input_path) do
    joined =
      if Path.type(input_path) == :absolute do
        input_path
      else
        Path.join(canonical_root, input_path)
      end

    if contains_parent_traversal?(input_path) do
      {:error,
       %Error{
         kind: :security_violation,
         message: "path traversal denied outside workspace: #{input_path}"
       }}
    else
      {:ok, joined}
    end
  end

  defp contains_parent_traversal?(path) do
    path
    |> Path.split()
    |> Enum.any?(&(&1 == ".."))
  end

  defp resolve_with_symlinks(path) do
    {existing_ancestor, remaining} = split_existing_ancestor(path, [])
    real_ancestor = realpath_prefix(existing_ancestor)
    resolved = Enum.reduce(remaining, real_ancestor, fn seg, acc -> Path.join(acc, seg) end)
    {:ok, resolved}
  end

  defp split_existing_ancestor(path, tail) do
    if File.exists?(path) or symlink?(path) do
      {path, tail}
    else
      parent = Path.dirname(path)

      if parent == path do
        {path, tail}
      else
        split_existing_ancestor(parent, [Path.basename(path) | tail])
      end
    end
  end

  defp realpath_prefix(path) do
    path
    |> Path.expand()
    |> Path.split()
    |> resolve_segments("", 0)
  end

  defp resolve_segments([], acc, _depth), do: if(acc == "", do: "/", else: acc)
  defp resolve_segments(_rest, acc, depth) when depth > 40, do: acc

  defp resolve_segments(["/" | rest], _acc, depth) do
    resolve_segments(rest, "/", depth)
  end

  defp resolve_segments([seg | rest], acc, depth) do
    next = Path.join(acc, seg)

    case File.read_link(next) do
      {:ok, target} ->
        target_abs =
          if Path.type(target) == :absolute do
            Path.expand(target)
          else
            Path.expand(target, acc)
          end

        combined = Path.split(target_abs) ++ rest
        resolve_segments(combined, "", depth + 1)

      {:error, _} ->
        resolve_segments(rest, next, depth)
    end
  end

  defp symlink?(path) do
    match?({:ok, %File.Stat{type: :symlink}}, File.lstat(path))
  end

  defp assert_within_root(resolved, canonical_root, original_input) do
    prefix = canonical_root <> "/"

    if resolved == canonical_root or String.starts_with?(resolved, prefix) do
      :ok
    else
      {:error,
       %Error{
         kind: :security_violation,
         message: "path escapes workspace jail: #{original_input}"
       }}
    end
  end
end
