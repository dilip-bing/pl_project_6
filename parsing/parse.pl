
%%%%%%%%%%%%%%%%%
% Your code here:
%%%%%%%%%%%%%%%%%

% the grammar we need to follow:
% Lines -> Line ; Lines | Line
% Line -> Num , Line | Num
% Num -> Digit | Digit Num
% Digit -> 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9

% start parsing - should consume everything (Rest becomes empty list)
parse(X):- lines(X,[]).

% parse multiple lines - either semicolon separated or just one line
lines(X,Rest):- line(X,[';'|R]),lines(R,Rest).
lines(X,Rest):- line(X,Rest).

% parse a line - numbers separated by commas or just one number
line(X,Rest):- num(X,[','|R]),line(R,Rest).
line(X, Rest):- num(X,Rest).

% parse a number - starts with a digit then maybe more digits
num(X,Rest):- digit(X,R),num_tail(R,Rest).

% keep consuming digits or stop
num_tail(X,Rest):- digit(X,R),num_tail(R,Rest).
num_tail(X,X).

% match single digits 0-9
digit(['0'|Rest],Rest).
digit(['1'|Rest],Rest).
digit(['2'|Rest], Rest).
digit(['3'|Rest],Rest).
digit(['4'|Rest],Rest).
digit(['5'|Rest],Rest).
digit(['6'|Rest], Rest).
digit(['7'|Rest],Rest).
digit(['8'|Rest],Rest).
digit(['9'|Rest],Rest).

% Example execution:
% ?- parse(['3', '2', ',', '0', ';', '1', ',', '5', '6', '7', ';', '2']).
% true.
% ?- parse(['3', '2', ',', '0', ';', '1', ',', '5', '6', '7', ';', '2', ',']).
% false.
% ?- parse(['3', '2', ',', ';', '0']).
% false.
