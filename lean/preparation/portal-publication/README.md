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

    Fatemeh Bibak, Flavio Del Santo and Borivoje Dakić, Quantum coherence in networks, arXiv:2407.11122v1 (2024). Phys. Rev. Lett. 133, 230201 (2024), DOI 10.1103/PhysRevLett.133.230201. Page 5 of arXiv:2407.11122v1, in the section “GENERALIZATION TO N-PARTY” beginning on page 4. The conjecture is in the paragraph beginning “We obtained classical bound” after equation 21. Equations 19 and 20 define the mixture and the coherence merit.

## Definitions and assumptions

    The number of parties is an integer $n\ge 2$. Each coordinate has binary outcomes. The mixing weight is $\gamma\in[0,1]$, and each $p_i,q_i$ is a probability mass function on $\{0,1\}$ with nonnegative values summing to one.

## Source attribution

Authors: Fatemeh Bibak, Flavio Del Santo, Borivoje Dakić

Location: Page 5 of arXiv:2407.11122v1, in the section “GENERALIZATION TO N-PARTY” beginning on page 4. The conjecture is in the paragraph beginning “We obtained classical bound” after equation 21. Equations 19 and 20 define the mixture and the coherence merit.

Fatemeh Bibak, Flavio Del Santo and Borivoje Dakić reported numerical optimization for two through ten parties and conjectured that one quarter is the maximum for every party count of at least two. Trureturing issue 21125 records the formulation. The cited Trureturing Lean theorem proves that every mixture of two binary product distributions has coherence merit at most one quarter and that this value is attained at every such party count.

Previous manuscript commit: `803dd77dfe252f5ad1a6a53d9d31a3336437563e`

## 中文题面

固定整数 $n\ge 2$。取 $\gamma\in[0,1]$，对每个 $1\le i\le n$ 取二元概率质量函数 $p_i,q_i$。对串 $a\in\{0,1\}^n$ 定义混合分布

$$
r(a)=\gamma\prod_{i=1}^{n}p_i(a_i)+(1-\gamma)\prod_{i=1}^{n}q_i(a_i).
$$

令 $E_n$ 和 $O_n$ 分别为汉明重量为偶数和奇数的串的集合。下式中，每个求和遍历相应集合内所有由不同串组成的有序对。

$$
C_n(r)=\frac12\left|
\sum_{\substack{a,b\in E_n\\a\ne b}}r(a)r(b)
-
\sum_{\substack{a,b\in O_n\\a\ne b}}r(a)r(b)
\right|.
$$

证明对每个 $n\ge 2$，$C_n(r)$ 在上述混合分布中的最大值都是 $1/4$。也就是说，每个允许的混合分布均满足 $C_n(r)\le 1/4$，且至少有一个允许的混合分布满足 $C_n(r)=1/4$。

## 中文来源说明

Fatemeh Bibak、Flavio Del Santo 和 Borivoje Dakić，《Quantum coherence in networks》，arXiv:2407.11122v1（2024 年）。期刊版见 Phys. Rev. Lett. 133, 230201（2024 年），DOI 10.1103/PhysRevLett.133.230201。arXiv:2407.11122v1 第 5 页。小节“GENERALIZATION TO N-PARTY”始于第 4 页。猜想见式（21）后以“We obtained classical bound”开头的一段。式（19）定义混合分布，式（20）定义相干性指标。

## Mathematical value

The conjecture identifies one quarter as the sharp classical threshold of the nonlinear coherence witness in the paper’s postselected ring model for every party count of at least two.

## 中文价值说明

该猜想断言，在论文的后选择环形网络模型中，只要至少有两方，无论参与方数是多少，非线性相干性见证量的精确经典阈值都是四分之一。
