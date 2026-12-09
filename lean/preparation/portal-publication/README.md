# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cope’s symmetric binary-outcome no-signalling detection threshold conjecture

## Original statement

    Alice and Bob each have $m$ measurement inputs, and each successful measurement returns a bit. For a no-signalling conditional distribution $p(a,b\mid x,y)$ and a common efficiency $\eta\in[0,1]$, let $p_\eta$ be the table obtained by independently replacing each party’s output by the failure symbol $F$ with probability $1-\eta$.
    
    Let $\eta^*(m)$ be the supremum of the efficiencies $\eta\in[0,1]$ for which $p_\eta$ is local for every binary-output no-signalling table $p$ with these inputs. Determine whether Cope’s conjectured equality
    $$
    \eta^*(m)=\frac{4}{m+4}
    $$
    holds for every integer $m\ge2$.

## Source or original work

    Thomas Cope, The Binary-Outcome Detection Loophole, arXiv:2005.03344v3. The conjecture is on p. 6, and the model and threshold are defined on pp. 2–3.

## Definitions and assumptions

    Here $x,y\in\{0,\ldots,m-1\}$, and $a,b\in\{0,1\}$. For each $(x,y)$ the four entries of $p$ are nonnegative and sum to one. The marginal $p_A(a\mid x)=\sum_b p(a,b\mid x,y)$ is independent of $y$, and $p_B(b\mid y)=\sum_a p(a,b\mid x,y)$ is independent of $x$.
    
    The loss model specifies all four cases by
    $$
    \begin{aligned}
    p_\eta(a,b\mid x,y)&=\eta^2p(a,b\mid x,y),\\
    p_\eta(a,F\mid x,y)&=\eta(1-\eta)p_A(a\mid x),\\
    p_\eta(F,b\mid x,y)&=\eta(1-\eta)p_B(b\mid y),\\
    p_\eta(F,F\mid x,y)&=(1-\eta)^2.
    \end{aligned}
    $$
    Locality means that $p_\eta$ is a convex combination of deterministic response pairs $(f,g)$, where $f$ depends only on $x$, $g$ depends only on $y$, and both take values in $\{0,1,F\}$. The mixture weights are independent of the inputs.
