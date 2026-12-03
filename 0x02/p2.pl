
read_file(Filename, Lines) :-
    open(Filename, read, Str, [encoding(utf8)]),
    read_lines(Str, Lines),
    close(Str).

read_lines(Stream, []) :-
    at_end_of_stream(Stream), !.

read_lines(Stream, Lines) :-
    read_line_to_string(Stream, Line),
    (   Line == end_of_file ->  Lines = []
    ;   Lines = [Line|Rest],
        read_lines(Stream, Rest)
    ).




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
    delete_one(r, Ins, InsMinR),
    optimizeAcc(InsMinR, r, [], OptimizedReverseM1),
    reverse(OptimizedReverseM1, OptimizedM1),
    Optimized = [r|OptimizedM1].
    

optimizeAcc([], _Current, Acc, Acc).
optimizeAcc(Instructions, Current, Acc, Optimized) :-
    % writeln(Current),
    % writeln(Instructions),
    getNextTarget(Current, Instructions, Optimal),
    % writeln(Optimal),
    delete_one(Optimal, Instructions, Remaining),
    % writeln(Remaining),
    optimizeAcc(Remaining, Optimal, [Optimal|Acc], Optimized).

delete_one(_, [], []).
delete_one(Term, [Term|Tail], Tail).
delete_one(Term, [Head|Tail], [Head|Result]) :-
  delete_one(Term, Tail, Result).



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

step(From, To, Step) :-
    List = [ r, o, y, g, b, v ],
    length(List, L),
    nth0(If, List, From),
    nth0(It, List, To),
    (   If < It ->  Step is It - If
    ;   Step is L - If + It
    ), !.



list_max_by([H|T], By, Max) :-
    list_max_by(T, By, H, Max).
list_max_by([], _By, Max, Max).
list_max_by([H|T], By, CurrMax, Max) :-
    arg(By, H, Hv),
    arg(By, CurrMax, CurrMaxV),
    (   Hv > CurrMaxV ->  list_max_by(T, By, H, Max)
    ;   list_max_by(T, By, CurrMax, Max)
    ).