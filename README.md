# A uniform upper bound for prescribed block sums in a random ordering of a finite abelian group

## Original statement

Let $G$ be a finite abelian group of order $n$ and let $x_1,\dots,x_n$ be a uniformly random ordering of its elements. Split the positions $1,\dots,n$ into $r+1$ nonempty blocks $B_0,\dots,B_r$ of sizes $b_0,\dots,b_r$, put $U_i=\sum_{j\in B_i}x_j$ and let $R$ be a block of largest size. Then for all targets $u_i\in G$, $$\mathbb{P}\left(U_i=u_i\text{ for all }i\ne R\right)\le (b_R+1)^{-r}\le\left(\frac{r+1}{n}\right)^{r}.$$

## Source or original work

Weiming Kong states this as the first inequality of Lemma 1 in a 2026 arXiv preprint on Lev's conjecture and proves it by exposing one free position in each block outside the largest one.

## Definitions and assumptions

The blocks are arbitrary nonempty sets of positions that together contain every position exactly once. They need not be intervals. No condition is imposed on the targets. The case $r=0$ of a single block is allowed and both bounds then equal one.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

On Lev's conjecture on random partial sums in finite abelian groups

https://arxiv.org/pdf/2612.33544v1

Paper 6b335e97735b7ec69de28586 / 13 / root

SHA-256: 30f7a7a938ab5f87a97e87a5f21339713e4330844a0919084c99f50be8e5bac9

Section 2 Joint block-sum estimates, page 2, Lemma 1, inequality (1)

Partition the $n$ positions into $r + 1$ specified nonempty blocks $B_0, \dots, B_r$, with sizes $b_0, \dots, b_r$. Write $U_i = \sum_{j \in B_i} x_j$ and $T = \sum_{g \in G} g$. Choose a largest block $R$. Given prescribed values $u_0, \dots, u_r$ with $\sum_i u_i = T$, omitting the target equation for $R$ does not change the event. In particular, the choice of reservoir need not depend on where a block occurs in the ordering. Lemma 1. For arbitrary prescribed targets, $$\mathbb{P}(U_i = u_i : i \ne R) \le (b_R + 1)^{-r} \le ((r + 1)/n)^r. \quad (1)$$ If $n \ge 8$ and $m = \min(\min_i b_i, \lfloor n/8 \rfloor)$, then $$\left|\mathbb{P}(U_i = u_i : i \ne R) - n^{-r}\right| \le (3/4)^m. \quad (2)$$
