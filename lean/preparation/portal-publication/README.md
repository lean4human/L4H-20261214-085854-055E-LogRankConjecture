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

## Source attribution

Authors: László Lovász, Michael Saks

Location: Lovász and Saks, FOCS 1988, pp. 81–90, as cited in Sudakov and Tomon, arXiv:2311.18524v1, printed p. 1, Section 1, opening paragraph and reference [11].

Lovász and Saks proposed the conjecture in 1988. Sudakov and Tomon restated it in 2023 and established a square-root rank upper bound via Theorem 1.1.

Previous manuscript commit: `27c6ec62811dd70bc7417c6603426ed0c9ec3458`

## 中文题名

对数秩猜想

## 中文题面

对数秩猜想问，是否存在绝对实常数 $C>0$ 和 $c>0$，使任意两个有限输入集上的布尔函数 $f:X\times Y\to\{0,1\}$ 都满足下式。
$$D(f)\le C\,\ell(r)^c+C,\qquad r=\operatorname{rank}_{\mathbb{R}}(M_f)$$
其中 $M_f$ 是以 $M_f(x,y)=f(x,y)$ 为元素的实通信矩阵，$D(f)$ 是 $f$ 的两方确定性通信复杂度。

## 中文假设

第一方知道 $x\in X$，第二方知道 $y\in Y$。在确定性二叉协议树的每个内部节点，由指定的一方根据自己的输入和已有通信记录发送一位。通信记录确定所到叶节点，双方均可读出叶节点标记的输出。协议对每个输入对都必须输出 $f(x,y)$。$D(f)$ 是此类协议树的最小深度。当 $r\ge 2$ 时取 $\ell(r)=\log_2 r$，并约定 $\ell(0)=\ell(1)=0$。

## 中文来源说明

László Lovász 与 Michael Saks 于 1988 年提出。猜想的表述见 Benny Sudakov 与 István Tomon 的《矩阵偏差与对数秩猜想》，arXiv:2311.18524v1（2023 年），印刷页第 1 页，第 1 节首段。
