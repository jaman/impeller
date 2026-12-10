defmodule Impeller.MixProject do
  use Mix.Project

  @version "0.2.0"
  @description "Direct Blender automation and interactive control from Elixir via the Python C API."
  @source_url "https://github.com/jaman/impeller"

  def project do
    [
      app: :impeller,
      version: @version,
      elixir: "~> 1.18",
      description: @description,
      source_url: @source_url,
      homepage_url: @source_url,
      start_permanent: Mix.env() == :prod,
      elixirc_options: [warnings_as_errors: true],
      compilers: [:elixir_make | Mix.compilers()],
      make_makefile: make_makefile(),
      make_targets: ["all"],
      make_clean: ["clean"],
      make_env: &make_env/0,
      package: package(),
      docs: docs(),
      deps: deps()
    ]
  end

  def application do
    [
      extra_applications: [:logger],
      mod: {Impeller.Application, []}
    ]
  end

  defp package do
    [
      licenses: ["MIT"],
      links: %{"GitHub" => @source_url},
      exclude_patterns: ["__pycache__", ".pyc"],
      files: ~w(
        lib
        c_src
        priv/python
        Makefile
        Makefile.win
        mix.exs
        .formatter.exs
        README.md
        CHANGELOG.md
        LICENSE
      )
    ]
  end

  defp docs do
    [
      main: "readme",
      source_ref: "v#{@version}",
      source_url: @source_url,
      extras: ["README.md", "CHANGELOG.md", "LICENSE"],
      groups_for_modules: [
        Core: [
          Impeller,
          Impeller.Session,
          Impeller.Transaction,
          Impeller.Ref,
          Impeller.Error,
          Impeller.Protocol
        ],
        "Modeling & Scene": [
          Impeller.Mesh,
          Impeller.Scene,
          Impeller.Blender
        ],
        "Multi-User & Concurrency": [
          Impeller.Workspace,
          Impeller.Pool,
          Impeller.Sandbox
        ],
        "RNA & Code Generation": [
          Impeller.RNA,
          Impeller.Codegen,
          Mix.Tasks.Impeller.Gen.Ops,
          Mix.Tasks.Impeller.InstallAddon
        ],
        "Generated Blender Ops": [
          Impeller.Ops.ExportScene,
          Impeller.Ops.ImportScene,
          Impeller.Ops.Mesh,
          Impeller.Ops.Object,
          Impeller.Ops.Wm
        ]
      ]
    ]
  end

  defp deps do
    [
      {:elixir_make, "~> 0.9", runtime: false},
      {:credo, "~> 1.7", only: [:dev, :test], runtime: false},
      {:ex_doc, "~> 0.34", only: :dev, runtime: false}
    ]
  end

  defp make_makefile do
    case :os.type() do
      {:win32, :nt} -> "Makefile.win"
      _ -> "Makefile"
    end
  end

  defp make_env do
    case :os.type() do
      {:win32, :nt} -> windows_make_env()
      _ -> %{}
    end
  end

  defp windows_make_env do
    existing_inc = System.get_env("IMPELLER_PYTHON_INCLUDE")
    existing_lib = System.get_env("IMPELLER_PYTHON_LIB")

    {detected_inc, detected_lib} =
      if existing_inc && existing_lib do
        {existing_inc, existing_lib}
      else
        detect_windows_python()
      end

    %{}
    |> maybe_put_env("IMPELLER_PYTHON_INCLUDE", existing_inc || detected_inc)
    |> maybe_put_env("IMPELLER_PYTHON_LIB", existing_lib || detected_lib)
  end

  defp detect_windows_python do
    script =
      "import os,sys,sysconfig;" <>
        "inc=sysconfig.get_path('include') or '';" <>
        "libs=os.path.join(sys.base_prefix,'libs');" <>
        "abi3=os.path.join(libs,'python3.lib');" <>
        "ver=os.path.join(libs,f'python{sys.version_info.major}{sys.version_info.minor}.lib');" <>
        "lib=abi3 if os.path.exists(abi3) else (ver if os.path.exists(ver) else '');" <>
        "print(inc+'\\n'+lib) if os.path.exists(os.path.join(inc,'Python.h')) and lib else None"

    [{"py", ["-3"]}, {"python", []}, {"python3", []}]
    |> Enum.find_value({nil, nil}, fn {exe, prefix} ->
      query_windows_python(exe, prefix ++ ["-c", script])
    end)
  end

  defp query_windows_python(exe, args) do
    case System.find_executable(exe) do
      nil ->
        nil

      bin ->
        case System.cmd(bin, args, stderr_to_stdout: true) do
          {output, 0} ->
            parse_windows_python_output(output)

          _ ->
            nil
        end
    end
  end

  defp parse_windows_python_output(output) do
    case output |> String.split(["\r\n", "\n"], trim: true) do
      [inc, lib | _] when inc != "" and lib != "" -> {inc, lib}
      _ -> nil
    end
  end

  defp maybe_put_env(map, _key, nil), do: map
  defp maybe_put_env(map, _key, ""), do: map
  defp maybe_put_env(map, key, val), do: Map.put(map, key, val)
end
