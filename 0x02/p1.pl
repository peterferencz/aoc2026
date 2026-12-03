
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




part_1 :-
    read_file('0x02/test.txt', Strings),
    % writeln(Strings),
    maplist(string_chars, Strings, InstructionLists),
    % writeln(InstructionLists),
    maplist(solve, InstructionLists, Solutions),
    writeln(Solutions).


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