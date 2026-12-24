# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do arbitrarily large nonprime labels have exactly four prime neighbours on Tatkiewicz’s grid?

## Original statement

    Number rows downwards and columns to the right, both starting at $0$. For the cell $(r,c)$ let $d=r+c$. Write the label
    $$L(r,c)=\frac{d(d+1)}{2}+1+\begin{cases}c& d\equiv 0\pmod 2,\\r& d\equiv 1\pmod 2.\end{cases}$$
    This puts $1$ at the upper left and reverses direction on successive antidiagonals.
    
    For a prime label $n$, set $a(n)=-1$. For any other label, including $1$, let $a(n)$ count the neighbours whose original labels are prime. Two different cells are neighbours when their row and column numbers each differ by at most one. This includes diagonal neighbours and counts only cells of the grid.
    
    At $8$ the prime neighbours are $2,5,7,13$, so $a(8)=4$. Are the indices $n$ with $a(n)=4$ unbounded? Equivalently, for every nonnegative integer $N$, is there a nonprime label $n>N$ with exactly four prime neighbours?

## Source or original work

    Witold Tatkiewicz posed both conjectures in October 2019. Open Math Agents credits Sudharsan Rajendiran with the joint statement, Abomination81 with the split and lania980 with the upper bound.

## Definitions and assumptions

    Rows and columns range over all nonnegative integers. Sequence indices are the original positive labels. Neighbours are tested before any labels are replaced.
