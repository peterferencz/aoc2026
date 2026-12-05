read_file(File, Lines) :-
    read_file_to_string(File, String, [encoding(utf8)]),
    split_string(String, "\n", "\r", Lines0),
    exclude(==(""), Lines0, Lines).

part_2 :-
    read_file('0x04/input.txt', Lines),
    maplist(string_chars, Lines, Parts),
    flatten(Parts, Barcode),
    % writeln(Barcode),
    solve(Barcode, Len),
    writeln(Len).


solve(Partials, Length) :-
    min_coherent_barcode(Partials, _Codes, 1, Length).

min_coherent_barcode(Partials, Codes, CurrentN, N) :-
    chunk_every(Partials, [CodeH|CodeR], CurrentN, Trunk),
    are_barcodes_same(CodeR, CodeH, FullCodes),
    same_barcode_truncks(Trunk, FullCodes, Codes), !,
    N = CurrentN.

min_coherent_barcode(Partials, Codes, CurrentN, N) :-
    Np1 is CurrentN + 1,
    min_coherent_barcode(Partials, Codes, Np1, N).


are_barcodes_same([], Pattern, Pattern).
are_barcodes_same([Code|Rest], CurrentPattern, Pattern) :-
    same_barcode(Code, CurrentPattern, NewPattern),
    are_barcodes_same(Rest, NewPattern, Pattern).

same_barcode_truncks(Partial, CurrentPattern, Pattern) :-
    length(Partial, L),
    firstn(L, CurrentPattern, Trunk, Rest),
    same_barcode(Partial, Trunk, TrunkPattern),
    append(TrunkPattern, Rest, Pattern).


same_barcode_char(C, C, C) :- C \== '?'.
same_barcode_char('?', C, C) :- C \== '?'.
same_barcode_char(C, '?', C) :- C \== '?'.
same_barcode_char('?', '?', '?').
same_barcode([], [], []).
same_barcode([B1H|B1R], [B2H|B2R], [OH|OR]) :-
    same_barcode_char(B1H, B2H, OH),
    same_barcode(B1R, B2R, OR).




with_index(Array, ArrayWithIndex) :-
    with_index(Array, ArrayWithIndex, 0).

with_index([], [], _CurrentIdx).
with_index([Head|Rest], [idx_val(CurrentIdx, Head)|IdxdRest], CurrentIdx) :-
    CurrentIdxp1 is CurrentIdx + 1,
    with_index(Rest, IdxdRest, CurrentIdxp1).




% the first `N` elements of `List` is `FirstN`, the rest is `Rest`
firstn(N, List, FirstN, Rest) :-
    length(FirstN, N),
    append(FirstN, Rest, List).


% chunk_every(List, [], N, List) :-
%     length(List, L),
%     L < N.
% chunk_every(List, Chunked, N, Rem) :-
%     length(List, L),
%     L >= N,
%     firstn(N, List, FirstN, Rest),
%     chunk_every(Rest, ChunkedRec, N, Rem),
%     Chunked = [FirstN | ChunkedRec].

chunk_every(List, Chunks, N, Rem) :-
    (   firstn(N, List, Chunk, Rest) ->
            Chunks = [Chunk|ChunksRest],
            chunk_every(Rest, ChunksRest, N, Rem)
    ;   Chunks = [],
        Rem = List
    ).

