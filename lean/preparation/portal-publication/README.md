# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barriga et al.’s 25-edge lower bound for the ten-mode discrete Fourier transform

## Original statement

    Is it true that every real symmetric $10\times 10$ coupling matrix $H$ with nonnegative off-diagonal entries and connected support has at least $25$ edges whenever there exist input and output phase matrices $\Phi^{\mathrm{in}},\Phi^{\mathrm{out}}$ such that $\Phi^{\mathrm{out}}\exp(-iH)\Phi^{\mathrm{in}}=F_{10}$?

## Source or original work

    Edgar Barriga et al., N-dimensional discrete Fourier transform via bosonic Hamiltonian, arXiv:2609.05644v1, 4 September 2026. §III.D, p. 11, third conjecture, lower inequality of Eq. (42) with N = 10 and ℓ = 5. The value ℓ = 5 is stated in the right column and in Table I.

## Definitions and assumptions

    Index the modes by $0,\ldots,9$ and set $(F_{10})_{xy}=\exp(-2\pi ixy/10)/\sqrt{10}$. The exponential of $-iH$ is the complex matrix exponential at unit evolution time. The phase matrices are complex diagonal matrices whose diagonal entries have modulus $1$. The support graph has one undirected edge for each $0\le x<y\le 9$ with $H_{xy}\ne 0$. The diagonal entries of $H$ are arbitrary real propagation terms.
