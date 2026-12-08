# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Girard–Gour’s Two-Qubit Binegativity Lower Bound at Fixed Concurrence and Negativity

## Original statement

    For a two-qubit density matrix $\rho$, let $\Gamma$ denote partial transposition on the second qubit and $X_-$ the positive semidefinite negative part of a Hermitian matrix $X$. Use the negativity and binegativity
    
    $$
    N(\rho)=2\operatorname{Tr}[(\rho^{\Gamma})_-],
    \qquad
    N_2(\rho)=\operatorname{Tr}[(\rho^{\Gamma})_-]+2\operatorname{Tr}[(((\rho^{\Gamma})_-)^{\Gamma})_-].
    $$
    
    For a unit vector $\psi$, its pure-state concurrence is $2|\psi_{00}\psi_{11}-\psi_{01}\psi_{10}|$. The mixed-state concurrence $C(\rho)$ is the infimum of the weighted average of this quantity over finite pure-state ensembles for $\rho$.
    
    Write $c=C(\rho)$ and $\nu=N(\rho)$. For every such $\rho$ with $\nu>0$, does the lower inequality conjectured in Eq. (9) hold?
    
    $$
    \nu\frac{(c+\nu)(\nu+1)}{(c+\nu)^2+2c(1-c)}\le N_2(\rho).
    $$
    
    The feasible pairs satisfy
    
    $$
    0\le c\le 1,\qquad \sqrt{(1-c)^2+c^2}-(1-c)\le\nu\le c.
    $$
    
    The appendix family attains the displayed bound for every feasible pair with $\nu>0$. At the separable pair $(0,0)$ the quotient has continuous extension $0$, which equals the binegativity.

## Source or original work

    Mark W. Girard and Gilad Gour, The binegativity of two qubits, arXiv:1701.02724v3 (10 February 2017), DOI 10.48550/arXiv.1701.02724. arXiv:1701.02724v3, p. 3, left inequality of Eq. (9) and the adjoining text. Eq. (5) gives the feasible pairs. Eq. (11) and Appendix B, Eqs. (B1)–(B2), give attainment.

## Definitions and assumptions

    $\rho$ is a positive semidefinite, trace-one operator on $\mathbb{C}^2\otimes\mathbb{C}^2$. The quotient is taken for $N(\rho)>0$.
