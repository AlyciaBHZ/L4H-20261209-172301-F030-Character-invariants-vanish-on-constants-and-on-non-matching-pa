# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Character invariants vanish on constants and on non-matching parity factors

## Original statement

    Let $m=2n$. For a nowhere-zero function $h:\mathbb F_2^m\to\mathbb C$ and $v\in\mathbb F_2^m$, define $\mathcal I_v(h)=\prod_{x\in\mathbb F_2^m}h(x)^{(-1)^{v\cdot x}}$. Here $v\cdot x$ is the $\mathbb F_2$ dot product, and the exponent $\pm1$ is an integer, so exponent $-1$ means the multiplicative inverse. Let $v\ne0$. Then (1) $\mathcal I_v(c)=1$ for every constant $c\ne0$. (2) If also $w\ne0$ and $w\ne v$, then $\mathcal I_v(x\mapsto g(w\cdot x))=1$ for every nowhere-zero $g:\mathbb F_2\to\mathbb C$.

## Source or original work

    Mathesis: huang-kosugi-nishi-matsushita-2024-reflection-diagonal-cnot-lower-bound, version 4.
    Original manuscript: https://github.com/mathesis-papers/10.5281-zenodo.23885960-reflection-symmetric-diagonal-synthesis-resolving-a-conjecture-of-huang/blob/22285548bf1708a6b38c3e5a821721186828d845/versions/v4/manuscript/note.tex
    Statement location: quote_1: bytes 5675..5857 sha256 43a05d356c073f958d4dba0b78e2b54982c20db2a7db8c2d2d89a748ff50a153; quote_2: bytes 5369..5425 sha256 a7a55a37671cd8076e9d08921705b4073d527859b11428a3a3f9a455815a88ec
    Mathesis target: mathesis-papers/10.5281-zenodo.23885960-reflection-symmetric-diagonal-synthesis-resolving-a-conjecture-of-huang/direct-8760d7f982ec1ac9b3064826
    Source SHA-256: 17b6f70419c1bf4bf31e637ca3fc8789f6b7160d65bf72a304e7172733127543
    Target SHA-256: 86915f51374cb7b4033bf51e1dfa676c089c31e7d561f7bcc21f3985010fd2ea
    Public package SHA-256: bb2541065c03b1aa03a578df7e9d27a33bd620985a33f74dee53a9aae4a376aa

## Definitions and assumptions

    definitions: For $m=2n$, a nonzero-valued $h:\mathbb F_2^m\to\mathbb C$ and $v\in\mathbb F_2^m$: $\mathcal I_v(h)=\prod_{x\in\mathbb F_2^m}h(x)^{(-1)^{v\cdot x}}$, where the exponents are the integers $\pm1$ (negative exponent = multiplicative inverse). $v\cdot x$ is the $\mathbb F_2$ dot product.
    
    domains: $n\in\mathbb N$; $v,w\in\mathbb F_2^{2n}$; $c\in\mathbb C$; $g:\mathbb F_2\to\mathbb C$.
    
    quantifiers: For all $n$, all $v\ne0$: (for all $c\ne0$, $\mathcal I_v(c)=1$) and (for all $w\ne0$ with $w\ne v$ and all nowhere-zero $g$, $\mathcal I_v(x\mapsto g(w\cdot x))=1$).
    
    assumptions: $v\ne0$; first part $c\ne0$; second part $w\ne0$, $w\ne v$, $g$ nonzero-valued.
    
    boundaries: $v=0$ excluded (then $\mathcal I_0(c)=c^{2^m}$ need not be 1). $w=0$ is a constant and covered by part 1; $w=v$ excluded (that is exactly the case that can give $-1$). For $n=0$ there is no nonzero $v$, so only $n\ge1$ is nonvacuous.
    
    nonvacuity: For $n\ge1$ take $v=e_1$, $w=e_2$ (or $w=e_1+e_2$ when $n=1$, as $m=2$), $g$ any nowhere-zero function, e.g. $g(0)=e^{-i\varphi/2}, g(1)=e^{i\varphi/2}$ as in the source's rotation factors.
    
    prerequisites: Elementary $\mathbb F_2$ linear algebra: existence of $u$ with $v\cdot u=1$, $w\cdot u=0$ for linearly independent $v,w$; fixed-point-free pairing $x\leftrightarrow x+u$.
