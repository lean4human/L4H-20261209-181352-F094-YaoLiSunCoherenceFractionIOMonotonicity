# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Yao–Li–Sun conjecture on nonmonotonicity of the quantum coherence fraction

## Original statement

    Is the quantum coherence fraction nonincreasing under every incoherent operation? Prove or disprove the following assertion. For every positive integer $d$, every density matrix $\rho$ on $\mathbb{C}^d$, and every incoherent operation $\Phi$ on the same space,
    $$
    C_{\mathcal F}(\Phi(\rho))\le C_{\mathcal F}(\rho).
    $$
    Yao, Li, and Sun conjectured that this universal inequality can fail. A counterexample must have $C_{\mathcal F}(\Phi(\rho))>C_{\mathcal F}(\rho)$.

## Source or original work

    Yao Yao, Dong Li, and C. P. Sun, Quantum coherence fraction, arXiv:1906.09789v1 (2019). Journal publication Phys. Rev. A 100, 032324 (2019), DOI 10.1103/PhysRevA.100.032324. § V, Discussion and Conclusion, p. 6, paragraph beginning “There still exist some interesting open questions”, first conjecture. See § II, p. 2, Eq. (3), the Kraus condition immediately below it, and Eq. (6).

## Definitions and assumptions

    Fix the computational basis $(e_j)_{j=0}^{d-1}$. A density matrix is positive semidefinite with trace one. Its quantum coherence fraction is
    $$
    C_{\mathcal F}(\rho)=\max_{\substack{\phi\in\mathbb{C}^d\\|\phi_j|=1/\sqrt d\ \text{for every }j}}\phi^\dagger\rho\phi.
    $$
    An incoherent operation admits a finite Kraus representation $\Phi(A)=\sum_{\alpha=1}^m K_\alpha A K_\alpha^\dagger$, with $K_\alpha\in M_d(\mathbb{C})$ and $\sum_{\alpha=1}^m K_\alpha^\dagger K_\alpha=I_d$. For each $\alpha$ and each diagonal density matrix $\sigma$, $K_\alpha\sigma K_\alpha^\dagger$ is diagonal, so each nonzero branch gives a diagonal density matrix after normalization. The quantified inequality compares the full channel output with the input.
