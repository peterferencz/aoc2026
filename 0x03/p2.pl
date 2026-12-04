

read_file(File, Lines) :-
    read_file_to_string(File, String, [encoding(utf8)]),
    split_string(String, "\n", "\r", Lines0),
    exclude(==(""), Lines0, Lines).

part_2 :-
    read_file('0x03/test.txt', Lines),
    maplist(string_chars, Lines, Matrix),
    % writeln(Matrix),
    trees(Matrix, Trees),
    % writeln(Trees),
    squares(Trees, Squares),
    length(Squares, NSq),
    writeln(NSq).


trees(Matrix, Trees) :-
    length(Matrix, H),
    nth0(0, Matrix, FirstRow),
    length(FirstRow, W),
    findall(tree(X, Y), (
        between(1, W, X),
        between(1, H, Y),
        nth1(Y, Matrix, Row),
        nth1(X, Row, #)
    ), Trees).

squares(Trees, Squares) :-
    sort(1, @=<, Trees, TreesSortedX),
    sort(2, @=<, TreesSortedX, TreesSorted),
    list_max_by(TreesSorted, 1, tree(MaxX, _)),
    list_max_by(TreesSorted, 2, tree(_, MaxY)),
    MaxSize is min(MaxX, MaxY) - 1,
    findall(square(TL, TR, BL, BR), (
        between(1, MaxSize, Size),
        member(TL, TreesSorted),
        TL = tree(TLx, TLy),

        TRx is TLx + Size,
        TRy = TLy,
        TR = tree(TRx, TRy),
        member(TR, TreesSorted),

        BLx = TLx,
        BLy is TLy + Size,
        BL = tree(BLx, BLy),
        member(BL, TreesSorted),
        
        BRx is TLx + Size,
        BRy is TLy + Size,
        BR = tree(BRx, BRy),
        member(BR, TreesSorted)
        
    %     between(1, TreesLen, TLi),
        
        
    %     between(1, TreesLen, TRi),
    %     between(1, TreesLen, BLi),
    %     between(1, TreesLen, BRi),
    %     member(TreesSorted, TL),
    %     member(TreesSorted, TR),
    %     member(TreesSorted, BL),
    %     member(TreesSorted, BR),
    %     nth1(TLi, TreesSorted, tree(TLx, TLy)),
    %     nth1(TRi, TreesSorted, tree(TRx, TRy)),
    %     nth1(BLi, TreesSorted, tree(BLx, BLy)),
    %     nth1(BRi, TreesSorted, tree(BRx, BRy)),
    %     TLx < TRx,
    %     BLx < BRx,
    %     TLy = TRy,
    %     TLy < BLy,
    %     BLy = BRy,
    %     YLDiff is TLy - BLy,
    %     YRDiff is TRy - BRy,
    %     XTDiff is TLx - TRx,
    %     XBDiff is BLx - BRx,
    %     YLDiff = YRDiff,
    %     YRDiff = XTDiff,
    %     XTDiff = XBDiff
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