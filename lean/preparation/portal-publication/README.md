# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Integer energies of the nearest-neighbor spin chain (Enciso–Finkel–González-López–Rodríguez Conjecture 2)

## Original statement

    Let $N\ge 5$ be the number of sites and $n\ge 2$ the number of spin states at each site, with spin parameter $M=(n-1)/2$. Let $\xi_1<\cdots<\xi_N$ be the ordered solution of the site equations
    $$
    \xi_i=\frac{1}{\xi_i-\xi_{i-1}}+\frac{1}{\xi_i-\xi_{i+1}}
    \qquad(1\le i\le N),
    $$
    where indices are cyclic, so $\xi_0=\xi_N$ and $\xi_{N+1}=\xi_1$.
    
    On the spin space $(\mathbb C^n)^{\otimes N}$ let $S_{i,i+1}$ exchange the spin states at sites $i$ and $i+1$, including the exchange of sites $N$ and $1$. The chain Hamiltonian is
    $$
    H=\sum_{i=1}^N\frac{I-S_{i,i+1}}{(\xi_i-\xi_{i+1})^2}.
    $$
    Determine whether the integer eigenvalues of $H$ are exactly $\{0,1,2\}$ when $n=2$ and exactly $\{0,1,2,3\}$ when $n\ge 3$, for every such $N$ and $n$.

## Source or original work

    A. Enciso, F. Finkel, A. González-López, and M. A. Rodríguez, A novel quasi-exactly solvable spin chain with nearest-neighbors interactions, arXiv:0704.3046v1, 23 April 2007. §3.1, Conjecture 2 after Table 4, p. 24 (integer-energy set).

## Definitions and assumptions

    $N$ and $n$ are integers with $N\ge 5$ and $n\ge 2$. The strictly increasing real sites satisfy Eq. (6) with cyclic indices, and $H$ has the normalization of Eq. (5).
