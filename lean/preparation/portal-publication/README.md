# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Log-Rank Conjecture

## Original statement

    The log-rank conjecture asks whether there exist absolute real constants $C>0$ and $c>0$ such that every Boolean function $f:X\times Y\to\{0,1\}$ on two finite input sets satisfies the following bound.
    $$D(f)\le C\,\ell(r)^c+C,\qquad r=\operatorname{rank}_{\mathbb{R}}(M_f).$$
    Here $M_f$ is the real communication matrix with entry $M_f(x,y)=f(x,y)$, and $D(f)$ is the deterministic two-party communication complexity of $f$.

## Source or original work

    Proposed by László Lovász and Michael Saks at FOCS 1988. See the opening paragraph of Section 1, printed p. 1, in Benny Sudakov and István Tomon, Matrix discrepancy and the log-rank conjecture, arXiv:2311.18524v1 (2023).

## Definitions and assumptions

    The first party knows $x\in X$ and the second knows $y\in Y$. At every internal node of a deterministic binary protocol tree, the designated party sends one bit determined by its own input and the preceding transcript. The transcript identifies the leaf, and both parties read its output label. The protocol must output $f(x,y)$ on every input pair. The cost $D(f)$ is the minimum depth of such a tree. Use $\ell(r)=\log_2 r$ for $r\ge 2$ and $\ell(0)=\ell(1)=0$.
