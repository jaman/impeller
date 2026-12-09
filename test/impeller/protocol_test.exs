defmodule Impeller.DoctestTest do
  use ExUnit.Case, async: true

  doctest Impeller.Codegen
  doctest Impeller.Error
  doctest Impeller.Mesh
  doctest Impeller.Protocol
  doctest Impeller.Ref
  doctest Impeller.Sandbox
  doctest Impeller.Transaction

  alias Impeller.Protocol

  test "encode_kwargs normalizes empty and non-empty keyword lists and maps" do
    assert Protocol.encode_kwargs(nil) == nil
    assert Protocol.encode_kwargs([]) == nil
    assert Protocol.encode_kwargs(%{}) == nil

    assert Protocol.encode_kwargs(size: 2.0, enter_editmode: false) == %{
             "size" => 2.0,
             "enter_editmode" => false
           }
  end
end
