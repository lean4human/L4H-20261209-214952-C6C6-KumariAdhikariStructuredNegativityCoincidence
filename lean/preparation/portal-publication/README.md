# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kumari–Adhikari’s conjecture on coincidence of negativity and structured negativity

## Original statement

    Must $N(\rho)=N_S(\rho)$ hold for every such $d$ and $\rho$ satisfying $q(\rho)=d(d-1)/2$?
    
    Use equation (6) for $N$, with the sum counted with multiplicity.
    $$
    N(\rho)=\frac{2}{d-1}\sum_{\lambda_i(\rho^{T_B})<0}
      \bigl|\lambda_i(\rho^{T_B})\bigr|.
    $$
    
    The structural physical approximation of the partial transpose is given by equation (7).
    $$
    \widetilde{\rho}=\frac{d}{d^3+1}I_{d^2}+\frac{1}{d^3+1}\rho^{T_B}.
    $$
    
    Equation (9) defines structured negativity, where $\lambda_{\min}$ is the least eigenvalue.
    $$
    N_S(\rho)=d(d^3+1)\max\left\{\frac{d}{d^3+1}
      -\lambda_{\min}(\widetilde{\rho}),\,0\right\}.
    $$

## Source or original work

    Anu Kumari and Satyabrata Adhikari, “Structured Negativity: A physically realizable measure of entanglement based on structural physical approximation,” arXiv:2209.03909v1, 8 September 2022.

## Definitions and assumptions

    Let $d\ge 2$ be an integer and let $\rho$ be a density matrix on $\mathbb{C}^d\otimes\mathbb{C}^d$, so $\rho$ is positive semidefinite and $\operatorname{tr}(\rho)=1$. Use the product basis and take the partial transpose on subsystem $B$.
    
    $$
    (\rho^{T_B})_{(i,j),(k,\ell)}=\rho_{(i,\ell),(k,j)}.
    $$
    
    Let $q(\rho)$ count the strictly negative eigenvalues of $\rho^{T_B}$ with multiplicity.
