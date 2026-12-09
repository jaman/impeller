defmodule Impeller.MixProject do
  use Mix.Project

  @version "0.1.0"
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
      make_targets: ["all"],
      make_clean: ["clean"],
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
end
