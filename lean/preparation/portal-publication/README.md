# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mohan–Tamon–Xu–Zhan Question 8(i) on Laplacian laziness of the double star

## Original statement

    For every integer $n\ge 4$, does the double star $DS(n-3,1)$ maximize Laplacian laziness among simple graphs on $n$ vertices for which both the graph and its complement are connected? In other words, does every such graph $G$ satisfy $\operatorname{tr}(G)\le \operatorname{tr}(DS(n-3,1))$?

## Source or original work

    Amulya Mohan, Christino Tamon, Yichi Xu, and Hanmeng Zhan. Laziness of Quantum Walks on Graphs. arXiv:2608.20739v1 (2026). DOI 10.48550/arXiv.2608.20739. §8 (Future work), question (i), p. 46 (PDF p. 46).

## Definitions and assumptions

    The graphs are finite, simple, undirected, and unweighted. The double star $DS(n-3,1)$ consists of two adjacent centers with $n-3$ leaves attached to one center and one leaf attached to the other.
    
    For a graph $G$, let $L=D-A$ be its Laplacian, with degree matrix $D$ and adjacency matrix $A$. For each distinct eigenvalue $\lambda$ of $L$, let $E_\lambda$ be the orthogonal projector onto the full $\lambda$-eigenspace. The Laplacian laziness is the unnormalized trace of the average mixing matrix, $\operatorname{tr}(G)=\sum_{u\in V(G)}\sum_\lambda (E_\lambda)_{uu}^{\,2}$.
