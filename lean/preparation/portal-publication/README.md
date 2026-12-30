# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A uniform upper bound for prescribed block sums in a random ordering of a finite abelian group

## Original statement

    Let $G$ be a finite abelian group of order $n$ and let $x_1,\dots,x_n$ be a uniformly random ordering of its elements. Split the positions $1,\dots,n$ into $r+1$ nonempty blocks $B_0,\dots,B_r$ of sizes $b_0,\dots,b_r$, put $U_i=\sum_{j\in B_i}x_j$ and let $R$ be a block of largest size. Then for all targets $u_i\in G$, $$\mathbb{P}\left(U_i=u_i\text{ for all }i\ne R\right)\le (b_R+1)^{-r}\le\left(\frac{r+1}{n}\right)^{r}.$$

## Source or original work

    Weiming Kong states this as the first inequality of Lemma 1 in a 2026 arXiv preprint on Lev's conjecture and proves it by exposing one free position in each block outside the largest one.

## Definitions and assumptions

    The blocks are arbitrary nonempty sets of positions that together contain every position exactly once. They need not be intervals. No condition is imposed on the targets. The case $r=0$ of a single block is allowed and both bounds then equal one.
