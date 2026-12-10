# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bibak–Del Santo–Dakić conjecture on the classical network coherence maximum

## Original statement

    Fix an integer $n\ge 2$. For $\gamma\in[0,1]$ and binary probability mass functions $p_i,q_i$ for $1\le i\le n$, define a distribution on strings $a\in\{0,1\}^n$ by
    
    $$
    r(a)=\gamma\prod_{i=1}^{n}p_i(a_i)+(1-\gamma)\prod_{i=1}^{n}q_i(a_i).
    $$
    
    Let $E_n$ and $O_n$ be the sets of strings with even and odd Hamming weight, respectively. In each sum below, take all ordered pairs of distinct strings in the indicated set.
    
    $$
    C_n(r)=\frac12\left|
    \sum_{\substack{a,b\in E_n\\a\ne b}}r(a)r(b)
    -
    \sum_{\substack{a,b\in O_n\\a\ne b}}r(a)r(b)
    \right|.
    $$
    
    Prove that for every $n\ge 2$, the maximum of $C_n(r)$ over these mixtures is $1/4$. That is, every admissible mixture has $C_n(r)\le 1/4$, and some admissible mixture has $C_n(r)=1/4$.

## Source or original work

    Fatemeh Bibak, Flavio Del Santo and Borivoje Dakić, Quantum coherence in networks, arXiv:2407.11122v1 (2024). Phys. Rev. Lett. 133, 230201 (2024), DOI 10.1103/PhysRevLett.133.230201. arXiv:2407.11122v1, p. 5, “Generalization of the inequality to n parties,” the paragraph beginning “We obtained classical bound” after Eq. (21). Eq. (19) defines the mixtures and Eq. (20) defines the merit. In the v1 source main.tex, these are lines 277–278, 248–253 and 263–271, respectively.

## Definitions and assumptions

    The number of parties is an integer $n\ge 2$. Each coordinate has binary outcomes. The mixing weight is $\gamma\in[0,1]$, and each $p_i,q_i$ is a probability mass function on $\{0,1\}$ with nonnegative values summing to one.
