defmodule Tally.Application do
  use Application

  @impl true
  def start(_type, _args) do
    counter = %{id: :tally_server, start: {:tally_server, :start_link, []}}
    Supervisor.start_link([counter], strategy: :one_for_one, name: Tally.Supervisor)
  end
end
