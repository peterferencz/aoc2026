
read_file(File, Lines) :-
    read_file_to_string(File, String, [encoding(utf8)]),
    split_string(String, "\n", "\r", Lines0),
    exclude(==(""), Lines0, Lines).



part_2 :-
    read_file('0x02/input.txt', Strings),
    % writeln(Strings),
    maplist(string_chars, Strings, InstructionLists),
    % writeln(InstructionLists),
    maplist(optimize, InstructionLists, Optimized),
    % writeln(Optimized),
    maplist(solve, Optimized, Solutions),
    writeln(Solutions).



optimize(Ins, Optimized) :-
    selectchk(r, Ins, InsMinR),
    optimizeAcc(InsMinR, r, [], OptimizedReverseM1),
    reverse(OptimizedReverseM1, OptimizedM1),
    Optimized = [r|OptimizedM1].
    

optimizeAcc([], _Current, Acc, Acc).
optimizeAcc(Instructions, Current, Acc, Optimized) :-
    % writeln(Current),
    % writeln(Instructions),
    getNextTarget(Current, Instructions, Optimal),
    % writeln(Optimal),
    selectchk(Optimal, Instructions, Remaining),
    % writeln(Remaining),
    optimizeAcc(Remaining, Optimal, [Optimal|Acc], Optimized).



getNextTarget(From, Instructions, Optimal) :-
    % List = [ r, o, y, g, b, v ],
    findall(dest(Step, To), (
        member(To, Instructions),
        step(From, To, Step)
    ), Destinations),
    list_max_by(Destinations, 1, dest(_, Optimal)).
    

solve(Instructions, Steps) :-
    solveAcc(Instructions, r, 0, Steps).

solveAcc([], _Current, Acc, Acc).
solveAcc([Ins|T], Current, Acc, Steps) :-
    step(Current, Ins, StepDiff),
    NewSteps is Acc + StepDiff,
    solveAcc(T, Ins, NewSteps, Steps).


color_index(r, 0).
color_index(o, 1).
color_index(y, 2).
color_index(g, 3).
color_index(b, 4).
color_index(v, 5).
color_length(6).
step(From, To, Step) :-
    color_length(L),
    color_index(From, If),
    color_index(To, It),
    Step is (It - If - 1) mod L + 1.



list_max_by([H|T], By, Max) :-
    list_max_by(T, By, H, Max).
list_max_by([], _By, Max, Max).
list_max_by([H|T], By, CurrMax, Max) :-
    arg(By, H, Hv),
    arg(By, CurrMax, CurrMaxV),
    (   Hv > CurrMaxV ->  list_max_by(T, By, H, Max)
    ;   list_max_by(T, By, CurrMax, Max)
    ).