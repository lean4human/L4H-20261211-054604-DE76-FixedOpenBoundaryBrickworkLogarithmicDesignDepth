# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Logarithmic approximate two-design depth of the fixed open-boundary brickwork

## Original statement

    For the full, fixed one-dimensional brickwork architecture with open boundaries, is the depth required to form a multiplicative approximate unitary two-design at most logarithmic in the number of sites? This is the logarithmic-depth upper-bound question explicitly posed in the introduction and Section Four of the source.
    
    Precisely, for every integer local dimension $q\ge 2$ and every fixed accuracy $0<\epsilon<1$, do there exist a real constant $C>0$ and an integer $N\ge 2$ such that, for every integer $n\ge N$, there is an integer depth $d\ge 0$ satisfying
    $$d\le C\log n,$$
    for which the brickwork second-moment channel $\Phi_{n,q,d}$ is an $\epsilon$-approximate unitary two-design in the multiplicative sense? Equivalently, both of the maps
    $$
    (1+\epsilon)\Phi_{\mathrm{Haar}}-\Phi_{n,q,d},
    \qquad
    \Phi_{n,q,d}-(1-\epsilon)\Phi_{\mathrm{Haar}}
    $$
    must be completely positive. Here $C$ and $N$ may depend on $q$ and $\epsilon$. This would supply the logarithmic upper bound on the depth required for all experiments to converge, matching the logarithmic-in-system-size lower bound from collision probabilities.

## Source or original work

    Daniel Belkin, James Allen and Bryan K. Clark, Apparent Universal Behavior in 2nd Moments of Random Quantum Circuits, arXiv preprint, version two, July 2026. Page two, Introduction, paragraph on the one-dimensional brickwork. Page ten, Section Four, subsection One, Prior work. Page eleven, Section Four, subsection Two, Results, open-boundary architecture.

## Definitions and assumptions

    The sites are indexed by $0,1,\ldots,n-1$, with Hilbert space $(\mathbb C^q)^{\otimes n}$. Layer $b$, for $0\le b<d$, contains a two-site gate on every pair $(i,i+1)$ with $0\le i<i+1<n$ and $i\equiv b\pmod 2$. Gates are independently sampled from normalized Haar measure on $U(q^2)$, including across layers. Idle sites carry the identity in each layer. Let $U$ be the chronological circuit product, with the earliest layer on the right. For every matrix $X$ on two copies of the system, set
    $$
    \Phi_{n,q,d}(X)=\mathbb E[(U^\dagger\otimes U^\dagger)X(U\otimes U)].
    $$
    The reference $\Phi_{\mathrm{Haar}}$ is the same channel with $U$ Haar distributed on $U(q^n)$. Complete positivity means that the Choi matrix is positive semidefinite. The exact Haar second moment used in the Lean target is the projector onto the two unnormalized identity and swap tensors: on a space of dimension $D\ge 2$, these have Gram matrix with diagonal $D^2$ and off-diagonal $D$. Its inverse gives the matrix entries of the Haar projector. The product of the gate moment matrices followed by Choi reshuffling therefore expresses the same channel order inequalities for every integer depth. The constants in the question concern fixed local dimension and fixed error tolerance as the number of sites tends to infinity.
