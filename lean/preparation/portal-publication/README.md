# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Alvarez–Losada–Portesi–Bosyk Conjecture 5 on the coherence–spectrum product bound

## Original statement

    Is it true that for every such dimension and density matrix the largest component of $\nu(\rho)\otimes\lambda(\rho)$ satisfies
    
    $$\nu_1(\rho)\lambda_1(\rho)\ge \frac{1}{d}\,?$$

## Source or original work

    Yanet Alvarez, Marcelo Losada, Mariela Portesi and Gustavo M Bosyk, “Complementarity between quantum coherence and mixedness: a majorization approach,” Communications in Theoretical Physics 75(5), 055102 (2023), DOI 10.1088/1572-9494/acc92f. Journal and PDF p. 7, §3.4, Conjecture 5, Eq. (20). Majorization and the dimension convention are on p. 2, §2.1, Eq. (8). Pure-state decompositions and the coherence vector are on p. 3, §2.2, Eqs. (9)–(12). The decreasingly ordered spectrum is defined on p. 4, §2.3.

## Definitions and assumptions

    Let $d\ge 2$ be an integer. Fix an orthonormal basis of $\mathbb C^d$, and let $\rho$ be any positive semidefinite $d\times d$ complex matrix of trace one in that basis.
    
    For a unit vector $\psi$, let $\mu^\downarrow(\psi)$ be the decreasing rearrangement of $(|\psi_i|^2)_{i=1}^d$. Let $U^{\mathrm{psd}}(\rho)$ consist of all $\sum_{j=1}^m p_j\mu^\downarrow(\psi_j)$ over finite pure-state decompositions $\rho=\sum_{j=1}^m p_j\psi_j\psi_j^*$ with $p_j\ge 0$, $\sum_{j=1}^m p_j=1$, and $\|\psi_j\|=1$ for every $j$.
    
    Write $u\preceq v$ for the order on decreasing probability vectors given by $\sum_{i=1}^k u_i\le \sum_{i=1}^k v_i$ for $1\le k<d$. Let $\nu(\rho)$ be the least upper bound of $U^{\mathrm{psd}}(\rho)$ in this order, and let $\lambda(\rho)$ be the eigenvalue vector of $\rho$ in decreasing order.
