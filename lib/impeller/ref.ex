defmodule Impeller.Ref do
  @moduledoc """
  Handle to a remote Python object owned by an `Impeller.Session`.

  Scalar values (`nil`, booleans, integers, floats, strings, raw bytes, and sets)
  are returned directly as Elixir terms. Any complex Blender or Python object
  (`bpy`, `Object`, `Mesh`, `Vector`, `dict`, etc.) is returned as an `%Impeller.Ref{}`
  that can be passed back into `Impeller.getattr/3`, `Impeller.call_method/5`,
  `Impeller.to_term/3`, or `Impeller.Transaction` steps.

  ## Lifecycle & Stale Handle Protection

  - **Pinned imports** (`Impeller.import_module/2`) have `generation: 0` and remain
    valid across scene reloads.
  - **Scene handles** carry the active scene `generation` (`>= 1`). When Blender
    reloads a `.blend` file or calls `Impeller.Scene.reset/2`, older handles are
    freed on Blender's side and any further use returns
    `{:error, %Impeller.Error{kind: :stale_handle}}`.
  - Release long-lived handles you no longer need with `Impeller.release/2`.

  ## Examples

      iex> ref = Impeller.Ref.new(self(), 2, 7)
      iex> inspect(ref)
      "#Impeller.Ref<gen=2 id=7>"
  """

  @enforce_keys [:session, :generation, :id]
  defstruct [:session, :generation, :id]

  @type t :: %__MODULE__{
          session: GenServer.server(),
          generation: non_neg_integer(),
          id: pos_integer()
        }

  @doc """
  Creates a new reference struct.
  """
  @spec new(GenServer.server(), non_neg_integer(), pos_integer()) :: t()
  def new(session, generation, id)
      when is_integer(generation) and generation >= 0 and is_integer(id) and id > 0 do
    %__MODULE__{session: session, generation: generation, id: id}
  end

  defimpl Inspect do
    import Inspect.Algebra

    def inspect(%Impeller.Ref{generation: gen, id: id}, _opts) do
      concat(["#Impeller.Ref<gen=", to_string(gen), " id=", to_string(id), ">"])
    end
  end
end
