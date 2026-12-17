# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Guttmann’s quartic conjecture for the square-lattice connective constant

## Original statement

    Is the connective constant
    $$
    C_2=\lim_{n\to\infty} f(n)^{1/n}
    $$
    of self-avoiding walks on the full square lattice the unique positive real root of the following equation?
    $$
    13t^4-7t^2-581=0.
    $$
    Jacobsen, Scullard, and Guttmann reported $C_2\approx 2.63815853032790$ by numerical extrapolation in 2016. The conjectured root is approximately $2.63815853034174$. These estimates provide evidence against the equality.

## Source or original work

    Anthony J. Guttmann’s historical conjecture, recorded in Jacobsen, Scullard, and Guttmann (2016), Section 1, page 2, equation (1). A precise related conjecture for Erdős Problem 528.

## Definitions and assumptions

    For each integer $n\ge 1$, let $f(n)$ count walks $(v_0,\ldots,v_n)$ in the full lattice $\mathbb{Z}^2$ with $v_0=(0,0)$. Each step changes one coordinate by $\pm 1$ and leaves the other unchanged. The $n+1$ vertices are pairwise distinct.
