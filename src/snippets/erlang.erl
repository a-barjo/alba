-module(todo_server).
-export([start/0, stop/0, add_task/1]).
-record(task, {id, title, done = false}).

% start the server process
start() ->
    spawn(todo_server, init, []).

stop() ->
    todo_server ! {stop}.

add_task(Title) ->
    todo_server ! {add, Title}.

% internal loop
init() ->
    loop(0, []).

loop(NextId, Tasks) ->
    receive
        {add, Title} ->
            Task = {task, NextId, Title, false},
            loop(NextId + 1, [Task | Tasks]);
        {stop} ->
            ok
    end.
