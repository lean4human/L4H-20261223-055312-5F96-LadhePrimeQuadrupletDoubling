# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Ladhe coauthors’ doubling question for prime quadruplet starts

## Original statement

    Call $p$ a start if $p,p+2,p+6,p+8$ are all prime. List the starts in increasing order as $p_1,p_2,\ldots$ for as long as they exist, beginning with $5,11,101,191,821$. For each existing $p_n$ define
    $$a(n)=\#\{q:q\text{ is a start},\ p_n+8<q<2(p_n+8)\}.$$
    
    Is $a(n)\ge1$ at every start with $n\ge5$? Equivalently, whenever a start $p$ has at least four smaller starts, must there be a start $q$ with $p+8<q<2(p+8)$?

## Source or original work

    Shubham Ladhe, Saloni Ladhe and Pankaj Ladhe asked the doubling question in Remark 3 of version 16, October 21, 2026. Pankaj Ladhe recorded the counting formulation in OEIS A401787 on November 5, 2026. Open Math Agents credits gblacher2 for its Lean statement.

## Definitions and assumptions

    The index begins at $1$. Only the first member $q$ of a counted quadruplet must lie in the open interval. No upper bound is imposed on $q+8$ separately.
