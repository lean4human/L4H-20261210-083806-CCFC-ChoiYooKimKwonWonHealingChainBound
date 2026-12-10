# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Choi–Yoo–Kim–Kwon–Won open problem (1) on a uniform bound for healing chains

## Original statement

    In Open Problem (1), Choi, Yoo, Kim, Kwon and Won ask whether the exchange chain in Proposition 15 has a uniform bound on its number of stages. Proposition 15 starts at a stuck tight set $S$ with $\mathrm{fr}(G-S)\ge 1$ and searches for an augmentable tight set of size $|S|$.
    
    The Lean target is the following necessary consequence of a uniform stage bound. Does there exist $C\in\mathbb{N}$ such that, for every $G$ as above and every stuck tight set $S$ with $\mathrm{fr}(G-S)\ge 1$, there is an augmentable tight set $T$ of size $|S|$ for which $|S\setminus T|\le C$?
    
    The chain starts at $T_0=S$. It reaches $T_j$ after $j$ single-vertex exchanges, then tests one more exchange at stage $j$. Each tested set therefore omits at most $j+1$ vertices of $S$. Refuting the displacement bound also refutes a uniform bound on the number of stages.

## Source or original work

    Jeehoon Choi, Suhwan Yoo, Chaeyeon Kim, Hee Young Kwon, and Changyeon Won, “Coordination three heals, coordination four is hard: the antiferromagnetic Potts model with a costly third state”, arXiv:2610.41277v1 (2026), DOI 10.48550/arXiv.2610.41277. Section VIII (Discussion), “Open problems,” item (1), printed and PDF p. 7. Appendix B defines tightness on p. 9, gives the chain rule and Proposition 15 on p. 10, and gives Corollary 16 on p. 11.

## Definitions and assumptions

    Let $G$ be a finite connected simple graph of maximum degree at most $3$, with $G\not\cong K_4$. For a graph $H$, let $\mathrm{fr}(H)$ be the minimum number of monochromatic edges over all two-colourings of $V(H)$. For a vertex set $X$, write $G-X$ for the subgraph induced by the vertices outside $X$ and put $\phi(X)=|X|+\mathrm{fr}(G-X)$. A vertex set $X$ is tight if it is independent and $\phi(X)=\mathrm{fr}(G)$. A tight set $X$ is augmentable if there is a vertex $v\notin X$ such that $X\cup\{v\}$ is tight. A tight set is stuck if no such vertex exists.
