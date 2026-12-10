defmodule Impeller.Blender do
  @moduledoc """
  Locates local Blender executables, queries Blender versions, and installs the
  *Impeller Live Bridge* GUI addon.

  ## Executable Resolution Order

  `find_executable/1` checks, in order:
  1. Explicit `blender_bin: "/path/to/blender"` option
  2. `IMPELLER_BLENDER_BIN` environment variable
  3. `blender` on `PATH` (and `blender.exe` on Windows)
  4. Standard OS install paths (`/Applications/Blender.app/Contents/MacOS/blender`,
     `/usr/bin/blender`, `/usr/local/bin/blender`, `/snap/bin/blender` on macOS/Linux;
     `C:/Program Files/Blender Foundation/Blender */blender.exe` on Windows)

  ## Examples

      {:ok, path} = Impeller.Blender.find_executable()
      {:ok, version} = Impeller.Blender.version()
      {:ok, addon_path} = Impeller.Blender.install_addon()
  """

  alias Impeller.Error

  @type os_type :: {:unix | :win32, atom()}

  @default_live_socket "~/.impeller/live.sock"
  @default_live_tcp_host "127.0.0.1"
  @default_live_tcp_port 41_337

  @candidate_paths [
    "/Applications/Blender.app/Contents/MacOS/blender",
    "/usr/bin/blender",
    "/usr/local/bin/blender",
    "/snap/bin/blender"
  ]

  @windows_blender_glob "C:/Program Files/Blender Foundation/Blender */blender.exe"

  @doc """
  Locates a Blender executable using the provided `:blender_bin` option,
  `IMPELLER_BLENDER_BIN`, `PATH`, or standard OS installation paths.
  """
  @spec find_executable(keyword()) :: {:ok, String.t()} | {:error, Error.t()}
  def find_executable(opts \\ []) do
    candidates = executable_candidates(opts) ++ extra_os_candidates(:os.type())

    case Enum.find(candidates, &executable?/1) do
      nil ->
        {:error,
         %Error{
           kind: :blender_not_found,
           message:
             "Blender executable not found; pass blender_bin: path or set IMPELLER_BLENDER_BIN"
         }}

      path ->
        {:ok, path}
    end
  end

  @doc """
  Returns the ordered list of candidate Blender executable paths for the given OS type.
  """
  @spec executable_candidates(keyword(), os_type(), (String.t() -> [String.t()])) ::
          [String.t() | nil]
  def executable_candidates(
        opts \\ [],
        os_type \\ :os.type(),
        wildcard_fun \\ &Path.wildcard/1
      )

  def executable_candidates(opts, {:win32, :nt}, wildcard_fun) do
    [
      Keyword.get(opts, :blender_bin),
      System.get_env("IMPELLER_BLENDER_BIN"),
      System.find_executable("blender"),
      System.find_executable("blender.exe")
    ] ++ candidate_paths({:win32, :nt}, wildcard_fun)
  end

  def executable_candidates(opts, os_type, wildcard_fun) do
    [
      Keyword.get(opts, :blender_bin),
      System.get_env("IMPELLER_BLENDER_BIN"),
      System.find_executable("blender")
    ] ++ candidate_paths(os_type, wildcard_fun)
  end

  @doc """
  Returns standard OS installation paths for Blender for the given OS type.
  """
  @spec candidate_paths(os_type(), (String.t() -> [String.t()])) :: [String.t()]
  def candidate_paths(os_type \\ :os.type(), wildcard_fun \\ &Path.wildcard/1)

  def candidate_paths({:win32, :nt}, wildcard_fun) do
    @windows_blender_glob
    |> wildcard_fun.()
    |> Enum.sort(:desc)
  end

  def candidate_paths(_os_type, _wildcard_fun), do: @candidate_paths

  @doc """
  Returns the version string reported by `blender --version`.
  """
  @spec version(keyword()) :: {:ok, String.t()} | {:error, Error.t()}
  def version(opts \\ []) do
    with {:ok, bin} <- find_executable(opts),
         {output, 0} <- System.cmd(bin, ["--version"], stderr_to_stdout: true) do
      first_line = output |> String.split("\n", parts: 2) |> hd() |> String.trim()
      {:ok, first_line}
    else
      {:error, %Error{} = error} ->
        {:error, error}

      {output, code} ->
        {:error,
         %Error{
           kind: :startup_failed,
           message: "blender --version exited with status #{code}: #{String.trim(output)}"
         }}
    end
  end

  @doc """
  Returns the absolute path to Impeller's compiled `priv/` directory.
  """
  @spec priv_dir() :: String.t()
  def priv_dir do
    :impeller
    |> :code.priv_dir()
    |> List.to_string()
  end

  @doc """
  Returns the path to the headless worker Python bootstrap script.
  """
  @spec headless_worker_script() :: String.t()
  def headless_worker_script do
    Path.join([priv_dir(), "python", "headless_worker.py"])
  end

  @doc """
  Returns the path to the live server runner Python bootstrap script.
  """
  @spec live_server_script() :: String.t()
  def live_server_script do
    Path.join([priv_dir(), "python", "live_server_runner.py"])
  end

  @doc """
  Returns the source path to the installable Blender GUI addon script.
  """
  @spec addon_source_path() :: String.t()
  def addon_source_path do
    Path.join([priv_dir(), "python", "blender_addon", "impeller_live.py"])
  end

  @doc """
  Returns the default Unix domain socket path for live GUI sessions on macOS and Linux.

  On Windows, live GUI sessions use loopback TCP instead (`default_live_tcp/0` or
  `Impeller.connect_live(host: "127.0.0.1", port: 41337)`).
  """
  @spec default_live_socket() :: String.t()
  def default_live_socket do
    Path.expand(@default_live_socket)
  end

  @doc """
  Returns the default `{host, port}` loopback TCP target for live GUI sessions.
  """
  @spec default_live_tcp() :: {String.t(), pos_integer()}
  def default_live_tcp do
    {@default_live_tcp_host, @default_live_tcp_port}
  end

  @doc """
  Returns the default live GUI transport endpoint for the given OS type:
  `{:unix, path}` on macOS/Linux and `{:tcp, host, port}` on Windows.
  """
  @spec default_live_endpoint(os_type()) ::
          {:unix, String.t()} | {:tcp, String.t(), pos_integer()}
  def default_live_endpoint(os_type \\ :os.type())

  def default_live_endpoint({:win32, :nt}),
    do: {:tcp, @default_live_tcp_host, @default_live_tcp_port}

  def default_live_endpoint(_os_type), do: {:unix, default_live_socket()}

  @doc """
  Returns the expected path to the compiled `_impeller_bridge` native extension
  for the current OS (`_impeller_bridge.pyd` on Windows, `_impeller_bridge.abi3.so`
  on macOS and Linux).
  """
  @spec bridge_binary_path(os_type()) :: String.t()
  def bridge_binary_path(os_type \\ :os.type())

  def bridge_binary_path({:win32, :nt}), do: Path.join(priv_dir(), "_impeller_bridge.pyd")
  def bridge_binary_path(_os_type), do: Path.join(priv_dir(), "_impeller_bridge.abi3.so")

  @doc """
  Installs `impeller_live.py` into Blender's user addons directory with
  `DEFAULT_PRIV_DIR` pre-configured for this Impeller build.

  Options:
  - `:addons_dir` — explicit destination directory (auto-detected from Blender if omitted)
  - `:blender_bin` — explicit Blender executable path used to detect the user addons path
  - `:enable` — when `true`, also enables `impeller_live` in Blender user preferences
    and saves userprefs (default `false`)
  """
  @spec install_addon(keyword()) :: {:ok, String.t()} | {:error, Error.t() | term()}
  def install_addon(opts \\ []) do
    with {:ok, addons_dir} <- resolve_addons_dir(opts),
         :ok <- File.mkdir_p(addons_dir),
         {:ok, source} <- File.read(addon_source_path()) do
      configured = configure_addon_priv_dir(source, priv_dir())
      dest = Path.join(addons_dir, "impeller_live.py")

      with :ok <- File.write(dest, configured),
           :ok <- maybe_enable_addon(Keyword.get(opts, :enable, false), opts) do
        {:ok, dest}
      end
    end
  end

  @doc """
  Enables the `impeller_live` addon in Blender's user preferences and saves userprefs.
  """
  @spec enable_addon(keyword()) :: :ok | {:error, Error.t()}
  def enable_addon(opts \\ []) do
    with {:ok, bin} <- find_executable(opts),
         {_output, 0} <-
           System.cmd(
             bin,
             [
               "--background",
               "--python-expr",
               "import bpy; bpy.ops.preferences.addon_enable(module='impeller_live'); bpy.ops.wm.save_userpref()"
             ],
             stderr_to_stdout: true
           ) do
      :ok
    else
      {:error, %Error{} = error} ->
        {:error, error}

      {output, code} ->
        {:error,
         %Error{
           kind: :startup_failed,
           message: "failed to enable impeller_live addon in Blender (exit #{code}): #{output}"
         }}
    end
  end

  defp maybe_enable_addon(true, opts), do: enable_addon(opts)
  defp maybe_enable_addon(_false, _opts), do: :ok

  @doc """
  Detects Blender's user `scripts/addons` directory by asking Blender directly.
  """
  @spec user_addons_dir(keyword()) :: {:ok, String.t()} | {:error, Error.t()}
  def user_addons_dir(opts \\ []) do
    with {:ok, bin} <- find_executable(opts),
         {output, 0} <-
           System.cmd(
             bin,
             [
               "--background",
               "--factory-startup",
               "--python-expr",
               "import bpy; print('IMPELLER_ADDONS_DIR=' + bpy.utils.user_resource('SCRIPTS', path='addons', create=True))"
             ],
             stderr_to_stdout: true
           ) do
      extract_addons_dir(output)
    else
      {:error, %Error{} = error} ->
        {:error, error}

      {output, code} ->
        {:error,
         %Error{
           kind: :startup_failed,
           message: "failed to query Blender user addons directory (exit #{code}): #{output}"
         }}
    end
  end

  defp resolve_addons_dir(opts) do
    case Keyword.get(opts, :addons_dir) do
      nil -> user_addons_dir(opts)
      dir when is_binary(dir) -> {:ok, Path.expand(dir)}
    end
  end

  defp extract_addons_dir(output) do
    output
    |> String.split("\n")
    |> Enum.find_value(fn line ->
      case line do
        "IMPELLER_ADDONS_DIR=" <> path -> {:ok, String.trim(path)}
        _ -> nil
      end
    end)
    |> normalize_addons_lookup(output)
  end

  defp normalize_addons_lookup({:ok, path}, _output), do: {:ok, path}

  defp normalize_addons_lookup(nil, output) do
    {:error,
     %Error{
       kind: :startup_failed,
       message: "could not parse Blender user addons directory from output: #{output}"
     }}
  end

  defp configure_addon_priv_dir(source, priv_path) do
    escaped = String.replace(priv_path, "\\", "\\\\")

    String.replace(
      source,
      ~s|DEFAULT_PRIV_DIR = os.environ.get("IMPELLER_PRIV_DIR", "")|,
      ~s|DEFAULT_PRIV_DIR = os.environ.get("IMPELLER_PRIV_DIR", "#{escaped}")|
    )
  end

  defp extra_os_candidates({:win32, :nt}) do
    other_drives =
      ?D..?Z
      |> Enum.map(&"#{<<&1>>}:/Program Files/Blender Foundation")
      |> Enum.filter(&File.dir?/1)
      |> Enum.flat_map(&Path.wildcard(&1 <> "/Blender */blender.exe"))

    user_local =
      Path.wildcard(
        Path.expand("~/AppData/Local/Programs/Blender Foundation/Blender */blender.exe")
      )

    steam =
      ["C:/Program Files (x86)/Steam/steamapps/common/Blender/blender.exe"] ++
        Enum.map(?C..?Z, &"#{<<&1>>}:/SteamLibrary/steamapps/common/Blender/blender.exe")

    package_managers = [
      Path.expand("~/scoop/apps/blender/current/blender.exe"),
      "C:/ProgramData/chocolatey/bin/blender.exe"
    ]

    ((other_drives ++ user_local) |> Enum.sort(:desc)) ++ steam ++ package_managers
  end

  defp extra_os_candidates(_os_type), do: []

  defp executable?(nil), do: false
  defp executable?(path) when is_binary(path), do: File.regular?(path) and not File.dir?(path)
end
