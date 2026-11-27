defmodule TallyTest do
  use ExUnit.Case, async: false

  test "calls from Elixir update the Erlang process, and a restart resets its state" do
    assert :tally_server.add(2) == 2
    assert :tally_server.add(5) == 7
    assert :tally_server.value() == 7

    previous = Process.whereis(:tally_server)
    monitor = Process.monitor(previous)
    Process.exit(previous, :kill)
    assert_receive {:DOWN, ^monitor, :process, ^previous, :killed}, 2_000
    assert is_pid(await_replacement(previous, System.monotonic_time(:millisecond) + 2_000))
    assert :tally_server.value() == 0
  end

  defp await_replacement(previous, deadline) do
    current = Process.whereis(:tally_server)

    cond do
      is_pid(current) and current != previous ->
        current

      System.monotonic_time(:millisecond) >= deadline ->
        flunk("counter did not restart")

      true ->
        Process.sleep(10)
        await_replacement(previous, deadline)
    end
  end
end
