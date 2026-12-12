# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bu and Xiong’s Cohering Power Bound for Quantum Channels

## Original statement

    For each $X\in\{\ell_1,r\}$, define the ordinary cohering power of $\Phi$ by
    $$
    \mathcal C_X(\Phi)=\max_{\delta\in\mathcal I_d}C_X\bigl(\Phi(\delta)\bigr).
    $$
    Does every finite-dimensional quantum channel $\Phi$ satisfy the full bound
    $$
    \mathcal C_{\ell_1}(\Phi)\ge\max\bigl\{\mathcal C_r(\Phi),\,2\mathcal C_r(\Phi)-1\bigr\}?
    $$

## Source or original work

    Kaifeng Bu and Chunhe Xiong, A note on cohering power and de-cohering power, arXiv version two dated March 2017. The question follows Proposition Six in Section Three on page four and asks whether Equation Fourteen extends to all quantum operations.

## Definitions and assumptions

    Let $d\ge 1$ and fix a reference orthonormal basis of $\mathbb C^d$. A state is a positive semidefinite matrix of trace one. Write $\Delta(\rho)$ for the diagonal part of $\rho$ in this basis and $\mathcal I_d$ for the set of all states diagonal in that basis.
    
    Let $\Phi$ be any completely positive trace-preserving linear map on $M_d(\mathbb C)$. Equivalently, allow every finite Kraus family $(K_a)_a$ with $\sum_a K_a^\dagger K_a=I_d$ and $\Phi(A)=\sum_a K_a A K_a^\dagger$.
    
    For every state $\rho$, set
    $$
    C_{\ell_1}(\rho)=\sum_{i\ne j}|\rho_{ij}|,\qquad C_r(\rho)=S(\Delta(\rho))-S(\rho),\qquad S(\rho)=-\operatorname{Tr}(\rho\log_2\rho).
    $$
    The entropy is evaluated on the eigenvalues, with the contribution at zero given by $0\log_2 0=0$. The two powers maximize their respective measures over the same set $\mathcal I_d$ and may attain their maxima at different inputs.
