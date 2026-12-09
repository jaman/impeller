defmodule Impeller.Error do
  @moduledoc """
  Structured exception and error tuple payload returned by `Impeller` operations.

  Pattern-match on `:kind` to handle specific failure modes cleanly:

  - `:python_error` — a Python exception was raised inside Blender (`type`, `message`, `traceback` populated)
  - `:stale_handle` — the `%Impeller.Ref{}` predates a scene reload (`details` contains generation numbers)
  - `:unauthorized_handle` — handle belongs to a different live client connection
  - `:security_violation` — blocked by the C sandbox (disallowed import/attribute) or workspace path jail
  - `:unauthorized` — actor lacks the required `:viewer`, `:editor`, or `:owner` role on an `Impeller.Workspace`
  - `:not_found` / `:already_exists` — workspace lookup or creation errors
  - `:disconnected` / `:timeout` / `:blender_not_found` / `:startup_failed` — transport and process errors

  ## Examples

      iex> err = Impeller.Error.from_wire({:python_error, %{type: "KeyError", message: "'Cube'", traceback: "tb"}})
      iex> {err.kind, err.type, err.message}
      {:python_error, "KeyError", "KeyError: 'Cube'"}

      iex> stale = Impeller.Error.from_wire({:stale_handle, 4, 2})
      iex> {stale.kind, stale.details}
      {:stale_handle, %{expected_generation: 4, handle_generation: 2}}

      iex> sec = Impeller.Error.from_wire({:security_violation, "module import denied in sandbox: os"})
      iex> sec.kind
      :security_violation
  """

  defexception [:kind, :type, :message, :traceback, :details]

  @type kind ::
          :python_error
          | :stale_handle
          | :unauthorized_handle
          | :security_violation
          | :unauthorized
          | :not_found
          | :already_exists
          | :protocol_error
          | :decode_error
          | :disconnected
          | :timeout
          | :blender_not_found
          | :startup_failed
          | :internal_error

  @type t :: %__MODULE__{
          kind: kind(),
          type: String.t() | nil,
          message: String.t(),
          traceback: String.t() | nil,
          details: term()
        }

  @doc """
  Normalizes a raw bridge error term into an `%Impeller.Error{}` struct.
  """
  @spec from_wire(term()) :: t()
  def from_wire({:python_error, %{type: type, message: message, traceback: traceback}}) do
    %__MODULE__{
      kind: :python_error,
      type: type,
      message: "#{type}: #{message}",
      traceback: traceback
    }
  end

  def from_wire({:stale_handle, expected_gen, got_gen}) do
    %__MODULE__{
      kind: :stale_handle,
      message:
        "stale Blender handle (scene generation #{expected_gen}, handle generation #{got_gen})",
      details: %{expected_generation: expected_gen, handle_generation: got_gen}
    }
  end

  def from_wire({:unauthorized_handle, msg}) do
    %__MODULE__{kind: :unauthorized_handle, message: to_string(msg)}
  end

  def from_wire({:security_violation, msg}) do
    %__MODULE__{kind: :security_violation, message: to_string(msg)}
  end

  def from_wire({:protocol_error, msg}) do
    %__MODULE__{kind: :protocol_error, message: to_string(msg)}
  end

  def from_wire({:decode_error, msg}) do
    %__MODULE__{kind: :decode_error, message: to_string(msg)}
  end

  def from_wire({:internal_error, msg}) do
    %__MODULE__{kind: :internal_error, message: to_string(msg)}
  end

  def from_wire(%__MODULE__{} = error), do: error

  def from_wire(other) do
    %__MODULE__{kind: :internal_error, message: inspect(other), details: other}
  end
end
