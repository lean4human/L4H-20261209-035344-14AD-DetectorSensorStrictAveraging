# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zhan–Gupta–Hillery Conjecture 2 on Strict Improvement by Averaging Detector-Sensor States

## Original statement

    Given one common detector unitary $U$, let $|\psi\rangle=\sum_x\psi_x|x\rangle$ and $|\psi'\rangle=\sum_x\psi'_x|x\rangle$ be normalized pure initial states in the tensor-product eigenbasis of $U$. Suppose that $|\psi_x|^2\ne|\psi'_x|^2$ for at least one basis word $x$ and that $P(|\psi\rangle,U)=P(|\psi'\rangle,U)$, where $P$ is the minimum error of identifying the firing sensor. Define
    $$
    |\psi_{\mathrm{avg}}\rangle=\sum_x\sqrt{\frac{|\psi_x|^2+|\psi'_x|^2}{2}}\,|x\rangle.
    $$
    Does $P(|\psi_{\mathrm{avg}}\rangle,U)<P(|\psi'\rangle,U)$ always hold?

## Source or original work

    Caitao Zhan, Himanshu Gupta and Mark Hillery, Optimizing Initial State of Detector Sensors in Quantum Sensor Networks, arXiv:2306.17401v6, 8 August 2024. Journal DOI 10.1145/3655028. §5, Conjecture 2, printed p. 11. The setting and the minimum-error objective are defined in §2, printed pp. 2–3, and the POVM constraints are in §6, Eqs. (17)–(20), printed p. 13.

## Definitions and assumptions

    There are $n\ge 1$ identical qubit sensors. Exactly one sensor fires, with prior $1/n$ for each sensor. The two eigenvalues of $U$ are $e^{\pm i\theta}$ with $0<\theta<\pi$ in radians, using the source's phase convention. A basis word $x\in\{0,1\}^n$ picks the minus or plus eigenvector at each sensor. For an initial state with coefficients $\psi_x$, firing sensor $i$ yields the final state with coefficients $\phi_i(x)=e^{i\theta(2x_i-1)}\psi_x$.
    
    The admissible measurements are all global POVMs $(M_i)_{i=0}^{n-1}$ with $M_i\succeq0$ and $\sum_i M_i=I$ on the full $n$-qubit space. The error is $P(|\psi\rangle,U)=1-\sup_M n^{-1}\sum_i\langle\phi_i|M_i|\phi_i\rangle$.
