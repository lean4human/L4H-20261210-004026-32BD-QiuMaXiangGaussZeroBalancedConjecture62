# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Qiu–Ma–Xiang Conjecture 6.2 on sharp thresholds for the zero-balanced Gauss hypergeometric quotient

## Original statement

    Let $F(a,b;c;r)={}_2F_1(a,b;c;r)$ be the Gauss hypergeometric function. Prove the following two sharp parameter classifications.
    
    1. For every fixed pair of real parameters $a>0$ and $b>0$,
    
    $$
    \left(
    \forall r\in(0,1),\quad
    \frac{\partial}{\partial b}
    \left[\frac{F(a+1,b+1;a+b+1;r)}{F(a,b;a+b;r)}\right]<0
    \right)
    \iff b\le\sqrt{a(a+1)}.
    $$
    
    2. For every real parameter $a$ with $0<a<1$,
    
    $$
    \left(
    \forall r\in(0,1),\quad
    \frac{F(a+1,2-a;2;r)}{F(a,1-a;1;r)}
    >
    \frac{F(a+1,5/2-a;5/2;r)}{F(a,3/2-a;3/2;r)}
    \right)
    \iff a\ge\frac37.
    $$

## Source or original work

    Song-Liang Qiu, Xiao-Yan Ma and Xue-Yan Xiang, Turán-Type Inequalities for Gaussian Hypergeometric Functions, and Baricz’s Conjecture, arXiv:2408.15723v1 (28 August 2024). §6, p. 22, Conjecture 6.2, both clauses, also answering Open Problem 6.1(1)–(2). The inequalities (1.6) and (1.7) are on p. 2 and F is defined in (1.2) on p. 1.

## Definitions and assumptions

    Use the real Gauss hypergeometric function on $0<r<1$, given by the convergent series
    
    $$
    F(a,b;c;r)=\sum_{n=0}^{\infty}\frac{(a)_n(b)_n}{(c)_n\,n!}r^n,
    \qquad
    (t)_n=\prod_{j=0}^{n-1}(t+j),\quad (t)_0=1.
    $$
    
    All the lower parameters in the displayed quotients are positive under the respective hypotheses. The denominator functions are zero-balanced: $c$ equals the sum of the two upper parameters. In the derivative, $a$ and $r$ are fixed and $a+b$ and $a+b+1$ vary with $b$.
