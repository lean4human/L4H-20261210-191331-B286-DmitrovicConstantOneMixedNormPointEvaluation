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

    D. Dmitrović, Norm of composition operator on mixed norm spaces, Operators and Matrices, volume 18, issue 3, 2024, pages 697 to 710. The conjecture appears at the end of section two on printed page 705. The definitions of the angular mean and mixed norm are on printed page 697. The wording and page references follow the archived transcription.

## Definitions and assumptions

    Let $\mathbb D=\{w\in\mathbb C:|w|<1\}$. For a holomorphic function $f$ on $\mathbb D$ and $0<r<1$, define its angular mean by
    
    $$
    M_p(r,f)=
    \begin{cases}
    \left(\dfrac{1}{2\pi}\displaystyle\int_0^{2\pi}|f(re^{i\theta})|^p\,d\theta\right)^{1/p},
    & 0<p<\infty,\\
    \displaystyle\sup_{0\le\theta\le 2\pi}|f(re^{i\theta})|,
    & p=\infty.
    \end{cases}
    $$
    
    For $\alpha>0$ define the mixed norm by
    
    $$
    \|f\|_{p,q,\alpha}=
    \begin{cases}
    \left(2\alpha q\displaystyle\int_0^1 r(1-r^2)^{\alpha q-1}M_p(r,f)^q\,dr\right)^{1/q},
    & 0<q<\infty,\\
    \displaystyle\sup_{0<r<1}(1-r^2)^\alpha M_p(r,f),
    & q=\infty.
    \end{cases}
    $$
    
    The space $H^{p,q,\alpha}$ consists of the holomorphic functions on $\mathbb D$ with $\|f\|_{p,q,\alpha}<\infty$. Use $1/\infty=0$.

## Source attribution

Authors: D. Dmitrović

Location: The conjecture appears at the end of section two on printed page 705. The definitions of the angular mean and mixed norm are on printed page 697. The wording and page references follow the archived transcription.

The archived transcription attributes the universal conjecture to D. Dmitrović. It records that Lemma Two establishes the bound with constant one when the angular exponent is infinite or when both exponents are finite and the radial exponent is at most the angular exponent. TrureTuring contributors later formally refuted the full conjecture by an admissible counterexample.

Previous manuscript commit: `93c767eed90d735b4e25b8333dd3975c4fd3656f`

## 中文题面

对任意 $0<p,q\le\infty$ 和 $0<\alpha<\infty$，是否每个 $f\in H^{p,q,\alpha}$ 及每个 $z\in\mathbb D$ 都满足下式？

$$
|f(z)|\le \frac{\|f\|_{p,q,\alpha}}{(1-|z|^2)^{\alpha+1/p}}
$$

## 中文假设

设 $\mathbb D=\{w\in\mathbb C:|w|<1\}$。对 $\mathbb D$ 上的全纯函数 $f$ 及 $0<r<1$，定义角向平均

$$
M_p(r,f)=
\begin{cases}
\left(\dfrac{1}{2\pi}\displaystyle\int_0^{2\pi}|f(re^{i\theta})|^p\,d\theta\right)^{1/p},
& 0<p<\infty,\\
\displaystyle\sup_{0\le\theta\le 2\pi}|f(re^{i\theta})|,
& p=\infty.
\end{cases}
$$

对 $\alpha>0$ 定义混合范数

$$
\|f\|_{p,q,\alpha}=
\begin{cases}
\left(2\alpha q\displaystyle\int_0^1 r(1-r^2)^{\alpha q-1}M_p(r,f)^q\,dr\right)^{1/q},
& 0<q<\infty,\\
\displaystyle\sup_{0<r<1}(1-r^2)^\alpha M_p(r,f),
& q=\infty.
\end{cases}
$$

$H^{p,q,\alpha}$ 由 $\mathbb D$ 上满足 $\|f\|_{p,q,\alpha}<\infty$ 的全纯函数组成。约定 $1/\infty=0$。

## 中文来源说明

D. Dmitrović，《Norm of composition operator on mixed norm spaces》，刊于 Operators and Matrices 2024 年第十八卷第三期，印刷页 697 至 710。猜想见印刷页 705 第二节末尾题为 CONJECTURE 的段落。角向平均和混合范数的定义见印刷页 697。措辞与页码依据固定档案的转录。

## Mathematical value

The conjecture asks whether the point evaluation bound holds with constant one for every admissible pair of mixed-norm exponents. Its denominator is one minus the squared modulus of the point, raised to the weight parameter plus the reciprocal of the angular exponent. The range includes a finite angular exponent paired with a larger radial exponent, including an infinite radial exponent.

## 中文价值说明

猜想询问，点值上界能否对所有允许的混合范数指数对取常数一。分母的底数是一减去求值点的模的平方，幂指数是权重参数与角向指数倒数之和。范围包括角向指数有限且径向指数更大的情形，也包括径向指数无穷的端点。
