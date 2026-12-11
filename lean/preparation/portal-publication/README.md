# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is the cube partition count asymptotic to the relaxed count?

## Original statement

    Let $p(n,n,n)$ count the multisets of box types that admit a tiling of $[0,n]^3$. Define
    $$
    R_n=[x^{n^3}]\prod_{1\le a\le b\le c\le n}(1-x^{abc})^{-1}.
    $$
    The coefficient $R_n$ counts multisets of individually fitting boxes with total volume $n^3$. Each sorted triple contributes its own factor, even when several types have the same volume. Does $p(n,n,n)/R_n$ tend to $1$ as $n$ tends to infinity? Equivalently, does every $\varepsilon>0$ admit a positive integer $N$ such that $\left|p(n,n,n)/R_n-1\right|<\varepsilon$ for every integer $n\ge N$?

## Source or original work

    Krystian Gajdzica, Robin Visser, Maciej Zakarczemny, and Błażej Żmija, Asymptotics for the rectangle and box partition functions, first arXiv version, Section Six, item two, cube ratio question, page sixteen.

## Definitions and assumptions

    The side length $n$ ranges over positive integers. The pieces are axis-parallel rectangular boxes with positive integer side lengths. Permuting a piece's three side lengths preserves its type. Each multiset is counted once regardless of how many tilings realize it. The all-unit-cube multiset gives $R_n>0$.
