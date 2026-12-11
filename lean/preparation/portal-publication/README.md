# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Maximum edge count of triangle-free graphs below the regularity threshold

## Original statement

    Let $\mathcal M$ be the class of finite simple undirected graphs with no triangle. For positive integers $d$ and $i$, let $f_{\mathcal M}(d,i)$ be the maximum number of edges of a graph $G\in\mathcal M$ with maximum degree at most $d$ and matching number at most $i$.
    
    Ahanjideh, Ekim and Yıldız conjecture that for every pair of natural numbers $d,i$ with $7\le d<i<Z(d)$,
    $$
    f_{\mathcal M}(d,i)=di+i-d+1.
    $$

## Source or original work

    Milad Ahanjideh, Tınaz Ekim and Mehmet Akif Yıldız. Maximum size of a triangle-free graph with bounded maximum degree and matching number. arXiv preprint 2207.02271, version 1, 2022. Conjecture 6.1 in Section 6, page 17.

## Definitions and assumptions

    The matching number $\nu(G)$ is the largest number of edges in a set of pairwise vertex-disjoint edges. A nonempty graph is factor-critical if deleting any single vertex leaves a perfect matching, meaning a matching covering all remaining vertices.
    
    For $d\ge 2$, let $Z(d)$ be the smallest matching number $\nu(H)$ of a triangle-free factor-critical graph $H$ that is $d$-regular if $d$ is even and almost $d$-regular if $d$ is odd. In the regular case every vertex has degree $d$. In the almost regular case one vertex has degree $d-1$ and every other vertex has degree $d$.
