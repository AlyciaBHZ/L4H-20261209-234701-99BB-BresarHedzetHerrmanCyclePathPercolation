# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Two-neighbor bootstrap percolation in a cycle–path direct product (Brešar–Hedžet–Herrman, Problem 5)

## Original statement

    Determine the exact 2-neighbor bootstrap percolation number $m(C_n\times P_m,2)$ of the direct product of an $n$-vertex cycle and an $m$-vertex path. Is the following formula valid for all integers $n\ge 3$ and $m\ge 1$?
    
    $$m(C_n\times P_m,2)=n.$$
    
    Proposition 3.3 gives the upper bound $n$. The authors note that equality holds when $m=2$ and identify $n,m\ge 3$ as the remaining range. When $m=1$, the direct product has no edges and all $n$ vertices must be infected initially.

## Source or original work

    Boštjan Brešar, Jaka Hedžet, and Rebekah Herrman, Bootstrap percolation and P3-hull number in direct products of graphs, arXiv:2403.10957v1 (16 March 2024). §6, printed and PDF p. 19, Problem 5 (“Determine m(Cₙ × Pₘ, 2).”) and the immediately following paragraph. Proposition 3.3, pp. 4–5, gives the upper bound. The authors identify n ≥ 3, m ≥ 3 as the remaining range.

## Definitions and assumptions

    Let $C_n$ and $P_m$ be the finite simple cycle and path on $n\ge 3$ and $m\ge 1$ vertices respectively. The direct product $G\times H$ has vertex set $V(G)\times V(H)$ and $(g,h)$ is adjacent to $(g',h')$ if and only if $g$ is adjacent to $g'$ in $G$ and $h$ is adjacent to $h'$ in $H$.
    
    For a finite graph $G$, start from a nonempty infected set $A_0\subseteq V(G)$ and update simultaneously by
    
    $$A_{t+1}=A_t\cup\{v\in V(G):|N_G(v)\cap A_t|\ge 2\}.$$
    
    Here $N_G(v)$ denotes the set of neighbors of $v$. The initial set percolates if $A_t=V(G)$ for some $t\ge 0$. The number $m(G,2)$ is the minimum of $|A_0|$ over all such percolating sets. The proposed formula therefore asserts both attainment by a set of size $n$ and that every percolating set has size at least $n$.
