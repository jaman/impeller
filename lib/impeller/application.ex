defmodule Impeller.Application do
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      {Registry, keys: :unique, name: Impeller.WorkspaceRegistry},
      {DynamicSupervisor, name: Impeller.SessionSupervisor, strategy: :one_for_one}
    ]

    Supervisor.start_link(children, strategy: :one_for_one, name: Impeller.Supervisor)
  end
end
