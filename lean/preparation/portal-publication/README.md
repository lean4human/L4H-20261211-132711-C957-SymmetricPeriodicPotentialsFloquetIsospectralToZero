# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Reflection-Symmetric Periodic Potentials Floquet Isospectral to Zero

## Original statement

    For every integer $q>3$, there exists a nonzero complex-valued $q\mathbb{Z}$-periodic potential $V$ satisfying $V(j)=V(q+1-j)$ for every $1\le j\le q$, such that $\Delta+V$ and $\Delta$ are Floquet isospectral.

## Source or original work

    Matthew Faust, Leo Friedman, Gavin O’Malley, Rolando Ramos, and Aaryan Sharma. Algebraic Properties of the Ideal of Spectral Invariants for the Discrete Laplacian. 2026. Section Four, Conjecture Two, page nine.

## Definitions and assumptions

    On the integer lattice, the discrete Laplacian acts by $(\Delta f)(j)=f(j-1)+f(j+1)$. A potential acts by multiplication. The periodicity condition is $V(j+q)=V(j)$ for all $j\in\mathbb{Z}$, so its values at sites $1,\ldots,q$ determine it.
    
    Floquet isospectrality means equality of the Floquet spectra, with multiplicities, at every Bloch phase on the unit circle. In one dimension this is equivalent to $\det(L_V(1)-\lambda I)=\det(L_0(1)-\lambda I)$ as polynomials in $\lambda$. The matrix $L_V(1)$ has diagonal entries $V(1),\ldots,V(q)$, entries one between cyclic neighbors, including the two corner entries, and all other entries zero. Here $L_0(1)$ is the matrix for the zero potential.
