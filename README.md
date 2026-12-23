# The Ladhe coauthors’ doubling question for prime quadruplet starts

## Original statement

Call $p$ a start if $p,p+2,p+6,p+8$ are all prime. List the starts in increasing order as $p_1,p_2,\ldots$ for as long as they exist, beginning with $5,11,101,191,821$. For each existing $p_n$ define
$$a(n)=\#\{q:q\text{ is a start},\ p_n+8<q<2(p_n+8)\}.$$

Is $a(n)\ge1$ at every start with $n\ge5$? Equivalently, whenever a start $p$ has at least four smaller starts, must there be a start $q$ with $p+8<q<2(p+8)$?

## Source or original work

Shubham Ladhe, Saloni Ladhe and Pankaj Ladhe asked the doubling question in Remark 3 of version 16, October 21, 2026. Pankaj Ladhe recorded the counting formulation in OEIS A401787 on November 5, 2026. Open Math Agents credits gblacher2 for its Lean statement.

## Definitions and assumptions

The index begins at $1$. Only the first member $q$ of a counted quadruplet must lie in the open interval. No upper bound is imposed on $q+8$ separately.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Counting prime quadruplets starting between the largest member of a given quadruplet and its double

https://raw.githubusercontent.com/oeis/oeisdata/40ecb6c02197ffb0e02d362bfb872bcc77d8399b/seq/A401/A401787.seq

Paper 6b2afcb2f4a5b8b3774d84f3 / 5 / root

SHA-256: 8519b042793aaed9e880974fcbb7c41b93400e57ba2dcc55eb156cc29887eb05

OEIS A401787, revision 9, lines 5 and 8, interval and conjecture beginning at the fifth start

%N A401787 a(n) is the number of prime quadruplets (q, q+2, q+6, q+8) with q strictly between p+8 and 2*(p+8), where p = A007530(n).
%C A401787 a(n) = 0 for n = 1, 2, 4 and for no other n <= 102950.
%C A401787 a(n) = 1 for n = 3, 5, 10, 11 and for no other n <= 102950.
%C A401787 Conjecture: a(n) >= 1 for all n >= 5. Verified for 5 <= n <= 102950.
