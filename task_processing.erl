
-module(hw5).
-export([myremoveduplicates/1, myintersection/2, mylast/1,
         myreverse/1, myreplaceall/3,
         process_task/1, process_task_list/1,
         map_tasks/2, filter_tasks_by_type/2,
         count_by_type/2, sum_results/1]).

% Part One:

% This function removes duplicates and keeps only the last occurrence
myremoveduplicates([]) -> [];
myremoveduplicates([H | T]) ->
    case lists:member(H, T) of
        true  -> myremoveduplicates(T);
        false -> [H | myremoveduplicates(T)]
    end.

% This returns elements which are common in both lists
myintersection([], _L2) -> [];
myintersection([H | T], L2) ->
    case lists:member(H, L2) of
        true  -> [H | myintersection(T, L2)];
        false -> myintersection(T, L2)
    end.

% This returns last element in list
mylast([])      -> [];
mylast([H])     -> [H];
mylast([_ | T]) -> mylast(T).

% This reverses a list
myreverse([])      -> [];
myreverse([H | T]) -> myreverse(T) ++ [H].

% This replaces all occurrences of Old to New
myreplaceall(_New, _Old, []) -> [];
myreplaceall(New, Old, [Old | T]) -> [New | myreplaceall(New, Old, T)];
myreplaceall(New, Old, [H | T])   -> [H   | myreplaceall(New, Old, T)].

%% Part Two A:

% pattern matches on task tuples and computes the result
process_task({compute, N})   -> N * N;
process_task({double, N})    -> N * 2;
process_task({increment, N}) -> N + 1;
process_task({negate, N})    -> -N;
process_task(_)              -> {error, unknown_task}.

% processes each task in the list and returns results
process_task_list([]) -> [];
process_task_list([H | T]) -> [process_task(H) | process_task_list(T)].

%% Part Two B:

% applies Fun to the data value of each task tuple
map_tasks(Fun, TaskList) ->
    lists:map(fun({Type, Data}) -> {Type, Fun(Data)} end, TaskList).

% keeps only tasks matching the given type
filter_tasks_by_type(TaskType, TaskList) ->
    lists:filter(fun({Type, _Data}) -> Type =:= TaskType end, TaskList).

% counts how many tasks match the given type
count_by_type(TaskType, TaskList) ->
    lists:foldl(
        fun({Type, _Data}, Acc) ->
            case Type =:= TaskType of
                true  -> Acc + 1;
                false -> Acc
            end
        end,
        0, TaskList).

% processes all tasks and sums up their results
sum_results(TaskList) ->
    lists:foldl(
        fun(Task, Acc) -> process_task(Task) + Acc end,
        0, TaskList).
