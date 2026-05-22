% Clingo examples demonstrating stable-model semantics.
% Run with: clingo filename.lp

% ============================================================
% 1. Graph 3-coloring
% ============================================================
node(1..5).
edge(1,2). edge(2,3). edge(3,4). edge(4,5). edge(5,1). edge(1,3).

% Each node gets exactly one of {red, green, blue}
1 { color(X, red); color(X, green); color(X, blue) } 1 :- node(X).

% No adjacent nodes share a color
:- edge(X, Y), color(X, C), color(Y, C).

#show color/2.

% ============================================================
% 2. The two-rule stable-model example from the math file
% ============================================================
% p :- not q.
% q :- not p.
% Should produce exactly two answer sets: {p} and {q}.

% ============================================================
% 3. Weighted vertex cover
% ============================================================
% { in_cover(X) } :- node(X).
% :- edge(X, Y), not in_cover(X), not in_cover(Y).
% #minimize { 1, X : in_cover(X) }.

% ============================================================
% 4. ITT Intent Engine encoding
% ============================================================
% Derivation:  eligible :- email_present, opted_in.
% Constraints:
%   :~ eligible, not sent. [10@1]         (priority 10)
%   :~ blocked, sent.      [100@2]        (priority 100; dominates)

email_present. opted_in. blocked.

eligible :- email_present, opted_in.

{ sent } :- email_present.

:~ eligible, not sent. [10@1]
:~ blocked, sent.      [100@2]

#show eligible/0.
#show sent/0.
