# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Han–Ji–Xiong Conjecture III.7 on the term count for the Sec q-grammar

## Original statement

    Let $G_{\mathrm{Sec}}$ be the $q$-derivative grammar with the following rules for every $j\ge 0$.
    
    $$
    R(x_j)=q^j(1+x_jx_{j+1}),\qquad R(y_j)=q^j y_jx_{j+1}.
    $$
    
    The $1$ in $R(x_j)$ denotes the empty word. The order $\rho$ sorts letters by decreasing index, placing $x_j$ before $y_j$ at equal index. Write $\uparrow$ for the operation that adds one to every index in a word. On a word $w_1\cdots w_m$ define
    
    $$
    D(w_1\cdots w_m)=\sum_{i=1}^{m}\rho\bigl(w_1\cdots w_{i-1}\,R(w_i)\,\uparrow(w_{i+1}\cdots w_m)\bigr).
    $$
    
    Extend $\rho$ and $D$ linearly over $\mathbb Z[q]$. Let $D^n$ denote $n$ iterations of $D$, and let $\Omega(E)$ count the distinct words of $E$ whose polynomial coefficients are nonzero after like terms have been collected.
    
    For every integer $n\ge 1$, the conjecture asserts the following formula, with $k$ an integer.
    
    $$
    \Omega(D^n(y_0))=
    \begin{cases}
    1 & n=1,\\
    3 & n=2,\\
    (20k^3+33k^2+k-6)/6 & n=2k+1,\ k\ge 1,\\
    (20k-17)(k+1)k/6 & n=2k,\ k\ge 2 .
    \end{cases}
    $$

## Source or original work

    Guo-Niu Han, Kathy Q. Ji and Huan Xiong, q-Derivative Grammar, arXiv:2604.23959v2, 23 June 2026. DOI 10.48550/arXiv.2604.23959. Appendix III, Conjecture III.7, printed and PDF p. 66. The grammar is defined in §3.10, p. 14.

## Definitions and assumptions

    The parameter $q$ is an indeterminate, coefficients lie in $\mathbb Z[q]$, and $x_j,y_j$ for $j\ge 0$ are noncommuting letters. Words are finite, including the empty word.
