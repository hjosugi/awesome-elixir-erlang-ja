-module(tally_server).
-behaviour(gen_server).

-export([start_link/0, add/1, value/0]).
-export([init/1, handle_call/3, handle_cast/2]).

start_link() -> gen_server:start_link({local, ?MODULE}, ?MODULE, [], []).
add(N) when is_integer(N) -> gen_server:call(?MODULE, {add, N}).
value() -> gen_server:call(?MODULE, value).

init([]) -> {ok, 0}.

handle_call({add, N}, _From, Count) when is_integer(N) ->
    NewCount = Count + N,
    {reply, NewCount, NewCount};
handle_call(value, _From, Count) ->
    {reply, Count, Count}.

handle_cast(_Message, Count) -> {noreply, Count}.
