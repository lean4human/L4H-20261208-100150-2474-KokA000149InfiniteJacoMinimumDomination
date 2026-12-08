# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kok’s Conjecture 2.12 on A000149 and minimum domination of the infinite linear Jaco graph

## Original statement

    Let $J_\infty(x)$ be the underlying simple undirected infinite linear Jaco graph, with vertices $v_1,v_2,\ldots$. For the base $e$ of the natural logarithm, put
    $$
    a(t)=\lfloor e^t\rfloor,\qquad t=0,1,2,\ldots,\qquad X=\{v_{a(t)}:t\ge 0\}.
    $$
    These are the indices of OEIS A000149. The artificially adjoined first vertex $v_1$ is included because $a(0)=1$.
    
    Is $X$ a $\gamma$-set of $J_\infty(x)$? This asks whether $X$ dominates the graph and has minimum cardinality among all dominating sets $D$, that is, $|X|\le |D|$ for every such $D$.

## Source or original work

    Johan Kok, Integer sequences with conjectured relation with certain graph parameters of the family of linear Jaco graphs, arXiv:2507.16500v1 (22 July 2025), DOI 10.48550/arXiv.2507.16500. arXiv:2507.16500v1, §2.3, Conjecture 2.12, first paragraph, printed and PDF p. 9. The preceding paragraph on p. 8 introduces the artificial initial 1.

## Definitions and assumptions

    All vertex labels are positive integers. Define the right endpoints successively by
    $$
    d_i=\#\{k:1\le k<i,\ i\le r_k\},\qquad r_i=2i-d_i.
    $$
    For $i<j$, the vertices $v_i$ and $v_j$ are adjacent precisely when $j\le r_i$. A set dominates if every vertex either belongs to it or is adjacent to one of its members. Cardinality is compared in the sense of an injection $X\hookrightarrow D$.
