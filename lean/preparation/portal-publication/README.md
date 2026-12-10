# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mehrdad’s §7.2 question on the planar thin-ring core

## Original statement

    Let $n$ be a positive integer. In the graph $G_{2,n}$ on $\mathbb{Z}^2$, distinct vertices are adjacent if their sup-norm distance is at most $n$. A core is a finite nonempty set in which each vertex has at least as many neighbors inside the set as outside it.
    
    Let $D_n$ consist of the primitive vectors $d=(a,b)\in\mathbb{Z}^2$ with $0<\lVert d\rVert_\infty\le n$ and with $a>0$ or $a=0<b$. Here primitive means $\gcd(|a|,|b|)=1$. Set $k_d=\lfloor n/\lVert d\rVert_\infty\rfloor$ and form the real zonotope $H_n=\sum_{d\in D_n}[0,k_d d]$ by Minkowski addition. Write $P_n$ for $H_n$ translated so that both coordinate minima are zero. For a lattice point $p$ and a nonnegative integer $j$, write $B_j(p)=p+[-j,j]^2$ for the closed real square. The thin ring is
    $$
    R_n=\{p\in P_n\cap\mathbb{Z}^2:B_{n+1}(p)\not\subseteq P_n\}.
    $$
    
    Is $R_n$ a core of $G_{2,n}$ for every $n\ge 1$? Equivalently, for every $n\ge 1$, is $R_n$ nonempty and does every $p\in R_n$ satisfy
    $$
    |R_n\cap B_n(p)|\ge 2n^2+2n+1?
    $$
    The closed-square count includes $p$ itself. Finiteness follows from the boundedness of $P_n$.

## Source or original work

    Navid Mehrdad, Minimum cores in lattice graphs: zonotope structure and quartic growth, arXiv:2611.18633v1 (6 October 2026). §7.2, p. 17. Definition 1.1 and equation (2), p. 1, give the core criterion. Equation (3), p. 2, defines the zonotope, and Appendix A.1, p. 18, describes its normalization.

## Definitions and assumptions

    The lattice is planar and $n\in\mathbb{Z}_{\ge 1}$. Choosing the opposite representative for any generator translates the zonotope by a lattice vector, which preserves the ring and its neighborhood counts up to translation.
