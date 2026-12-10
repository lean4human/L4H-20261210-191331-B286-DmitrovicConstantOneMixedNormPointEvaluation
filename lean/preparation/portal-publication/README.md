# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Dmitrović’s constant-one point evaluation conjecture for mixed-norm spaces

## Original statement

    For every $0<p,q\le\infty$ and $0<\alpha<\infty$, does every $f\in H^{p,q,\alpha}$ and every $z\in\mathbb D$ satisfy
    
    $$
    |f(z)|\le \frac{\|f\|_{p,q,\alpha}}{(1-|z|^2)^{\alpha+1/p}}\,?
    $$

## Source or original work

    D. Dmitrović, “Norm of composition operator on mixed norm spaces,” Operators and Matrices 18(3) (2024), 697–710. DOI 10.7153/oam-2024-18-42. End of §2, “CONJECTURE,” printed p. 705. The mixed-norm definitions are on printed p. 697.

## Definitions and assumptions

    Let $\mathbb D=\{w\in\mathbb C:|w|<1\}$. For a holomorphic function $f$ on $\mathbb D$ and $0<r<1$, define its angular mean by
    
    $$
    M_p(r,f)=
    \begin{cases}
    \left(\dfrac{1}{2\pi}\displaystyle\int_0^{2\pi}|f(re^{i\theta})|^p\,d\theta\right)^{1/p},
    & 0<p<\infty,\
    \displaystyle\sup_{0\le\theta\le 2\pi}|f(re^{i\theta})|,
    & p=\infty.
    \end{cases}
    $$
    
    For $\alpha>0$ define the mixed norm by
    
    $$
    \|f\|_{p,q,\alpha}=
    \begin{cases}
    \left(2\alpha q\displaystyle\int_0^1 r(1-r^2)^{\alpha q-1}M_p(r,f)^q\,dr\right)^{1/q},
    & 0<q<\infty,\
    \displaystyle\sup_{0<r<1}(1-r^2)^\alpha M_p(r,f),
    & q=\infty.
    \end{cases}
    $$
    
    The space $H^{p,q,\alpha}$ consists of the holomorphic functions on $\mathbb D$ with $\|f\|_{p,q,\alpha}<\infty$. Use $1/\infty=0$.
