

read_file(File, Lines) :-
    read_file_to_string(File, String, [encoding(utf8)]),
    split_string(String, "\n", "\r", Lines0),
    exclude(==(""), Lines0, Lines).

part_1 :-
    read_file('0x03/input.txt', Lines),
    maplist(string_chars, Lines, Matrix),
    % writeln(Matrix),
    trees(Matrix, Trees),
    % writeln(Trees),
    squares(Trees, Squares),
    length(Squares, NSq),
    writeln(NSq).


trees(Matrix, Trees) :-
    findall(tree(X, Y), (
        nth1(Y, Matrix, Row),
        nth1(X, Row, #)
    ), Trees).

squares(Trees, Squares) :-
    sort(1, @=<, Trees, TreesSortedX),
    sort(2, @=<, TreesSortedX, TreesSorted),
    % list_max_by(TreesSorted, 1, tree(MaxX, _)),
    % list_max_by(TreesSorted, 2, tree(_, MaxY)),
    % MaxSize is min(MaxX, MaxY) - 1,
    findall(square(TL, TR, BL, BR), (
        % between(1, MaxSize, Size),
        nth1(TLi, TreesSorted, TL),
        TL = tree(TLx, TLy),

        nth1(TRi, TreesSorted, TR),
        TRi > TLi,
        TR = tree(TRx, TLy),
        Size is TRx - TLx,

        BLy is TLy + Size,
        BL = tree(TLx, BLy),
        nth1(BLi, TreesSorted, BL),
        BLi > TLi,
        
        BRx is TLx + Size,
        BRy is TLy + Size,
        BR = tree(BRx, BRy),
        nth1(BRi, TreesSorted, BR),
        BRi > TLi
    ), Squares).

list_max_by([H|T], By, Max) :-
    list_max_by(T, By, H, Max).
list_max_by([], _By, Max, Max).
list_max_by([H|T], By, CurrMax, Max) :-
    arg(By, H, Hv),
    arg(By, CurrMax, CurrMaxV),
    (   Hv > CurrMaxV ->  list_max_by(T, By, H, Max)
    ;   list_max_by(T, By, CurrMax, Max)
    ).