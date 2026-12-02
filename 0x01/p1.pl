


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
    read_file('0x01/input.txt', Strings),
    maplist(atom_number, Strings, Numbers),
    sort(0, @>=, Numbers, SortedNumbers),
    n_sequential(SortedNumbers, Sequentials),
    sort(2,  @>=, Sequentials,  SortedSequentials),
    % writeln(SortedSequentials),
    take(3, SortedSequentials, MostCommon3Runs),
    % writeln(MostCommon3Runs),
    maplist(arg(1), MostCommon3Runs, MostCommon3),
    % writeln(MostCommon3),
    product(MostCommon3, Result),
    writeln(Result).


n_sequential([], []).
n_sequential([Head|Tail], Result) :-
    n_sequential(Tail, Head, 1, Result).
n_sequential([], CurrEl, CurrN, [run(CurrEl, CurrN)]).
n_sequential([Head|Tail], CurrEl, CurrN, ResArr) :-
    (   Head == CurrEl ->
            Np1 is CurrN + 1,
            n_sequential(Tail, CurrEl, Np1, ResArr)
    ;   ResArr = [run(CurrEl, CurrN)|Rest],
        n_sequential(Tail, Head, 1, Rest)
    ).


product([], 0).
product([H|T], Res) :-
    product(T, H, Res).
product([], Curr, Curr).
product([H|T], Curr, Res) :-
    NextCurr is Curr * H,
    product(T, NextCurr, Res).

take(0, _List, []) :- !.
take(N, [Head|Rest], [Head|Result]) :-
    N > 0,
    Nm1 is N - 1,
    take(Nm1, Rest, Result).