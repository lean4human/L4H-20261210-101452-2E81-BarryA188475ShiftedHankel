# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barry’s OEIS A188475 conjecture on shifted Hankel determinants

## Original statement

    Let $q$ be the one-based sequence from OEIS A137398 defined by the recurrence below. Prove that for every nonnegative integer $n$ the Hankel matrix of size $n+1$ satisfies
    
    $$
    \det\bigl(q(i+j+2)\bigr)_{0\le i,j\le n}
    =1+2\sum_{k=0}^{n}k^2
    =\frac{2n^3+3n^2+n+3}{3}.
    $$

## Source or original work

    Paul Barry, The On-Line Encyclopedia of Integer Sequences, A188475 (2011). A188475, revision 2, COMMENTS (“Hankel transform of A137398(n+1) (conjecture).”). See NAME for the cubic and OFFSET for the starting index 0. The historical zero-based A137398 shift becomes $q(i+j+2)$ under the current one-based indexing.

## Definitions and assumptions

    Let $C_k=\frac{1}{k+1}\binom{2k}{k}$ be the $k$-th Catalan number. Set $q(1)=0$, $q(2)=1$ and $q(3)=2$. For every integer $r\ge 4$, define
    
    $$
    q(r)=2q(r-1)+2q(r-2)+\sum_{k=1}^{r-3} C_k\,q(r-k-1).
    $$
    
    The determinant and the cubic expression are evaluated in $\mathbb{Q}$.
