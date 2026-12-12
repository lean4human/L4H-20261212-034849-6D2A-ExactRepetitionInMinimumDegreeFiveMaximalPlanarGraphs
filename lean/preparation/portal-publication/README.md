# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Exact repetition number in maximal planar graphs of minimum degree five at orders divisible by three

## Original statement

    For a finite simple graph $G$, let $\mathrm{rep}(G)$ be the greatest number of vertices of any one degree. Let $\mathrm{MP}(n,5,0)$ be the minimum of $\mathrm{rep}(G)$ over maximal planar graphs on $n$ vertices whose minimum degree is exactly five. Is the following equality true for every integer $n>48$ divisible by $3$?
    
    $$\mathrm{MP}(n,5,0)=\frac{n+12}{3}$$
    
    Theorem 12(ii) proves the lower bound $\mathrm{MP}(n,5,0)\ge\left\lceil (n+12)/3\right\rceil$. At the orders in question, attaining the bound is equivalent to realizing the degree sequence $5^s6^s7^{s-12}$ with $s=(n+12)/3$ as a maximal planar graph. The exact values from the search after Example 18 cover $n\in\{24,27,\ldots,48\}$. Theorem 17 gives a square-root error along $n=3L^2+3L+7$ for integers $L\ge 4$, and Theorem 50 gives $\mathrm{MP}(n,5,0)=n/3+O(\sqrt n)$ for all sufficiently large $n$.

## Source or original work

    Yair Caro, Riste Škrekovski and Christina Zarb, Spreads of degrees in maximal planar graphs – an exposition (2026), Section Three, subsection Two, paragraph after Example Eighteen.

## Definitions and assumptions

    $n\in\mathbb{N}$, $n>48$, and $3\mid n$. The graphs are finite, simple, and maximal planar, with minimum degree exactly five.
