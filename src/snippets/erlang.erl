-module(counter).
-export([start/0, loop/0, inc/1, val/1]).

loop() ->
   receive
      {inc, Pid} -> Pid ! ok, loop();
      {val,  Pid} -> Pid ! 0,  loop();
      stop -> ok
   end.

inc(Pid) -> Pid ! {inc, self()}, receive ok -> ok end.
val(Pid) -> Pid ! {val, self()}, receive V -> V end.
start() -> spawn(fun loop/0).
