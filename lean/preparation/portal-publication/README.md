# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A sharper surplus-six upper bound for additive pairwise maximin share

## Original statement

    Is there a single rational factor $q$ with $0\le q<\frac{73418961428898171}{74384579640240188}$ such that, for every integer $n\ge 3$, some strictly positive integer additive profile on $n$ agents and exactly $n+6$ indivisible goods has optimal pairwise maximin share (PMMS) approximation factor at most $q$?

## Source or original work

    Haoyu Wu, Zhe Hou and Jin Song Dong (2026), Sharp Nonexistence Threshold and Constant-Surplus Lifting for Pairwise Maximin Share, arXiv:2612.14349v1. Section 6, item 2, the surplus-six clause, PDF page 7.

## Definitions and assumptions

    For agent $i$, let $v_i(S)=\sum_{g\in S}w_{ig}$ with all $w_{ig}$ positive integers. An allocation $A=(A_1,\dots,A_n)$ is a complete labelled partition, with empty bundles allowed. For $i\ne j$ the pairwise benchmark is $\mu_i^{(2)}(A_i\cup A_j)=\max_{T\subseteq A_i\cup A_j}\min\{v_i(T),v_i((A_i\cup A_j)\setminus T)\}$. The allocation score is the minimum of $1$ and the ratios of $v_i(A_i)$ to the benchmark over ordered pairs with positive benchmark. The score is $1$ if there are no such pairs. The optimal factor is the maximum of this score over complete allocations.
