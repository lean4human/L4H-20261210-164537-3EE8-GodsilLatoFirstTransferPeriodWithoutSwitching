# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Godsil–Lato’s question on the first transfer time relative to the period without switching symmetry

## Original statement

    Determine the possible ratios of the first perfect state transfer time from a vertex $a$ to a distinct vertex $b$ to the minimum vertex period at $a$, over finite unweighted oriented graphs admitting such a transfer and having no switching automorphism sending $a$ to $b$.
    
    Prove that a real number $r$ occurs as such a ratio if and only if
    $$
    0<r<1\quad\text{and}\quad\cos(2\pi r)\in\mathbb{Q}.
    $$

## Source or original work

    Chris Godsil and Sabrina Lato, Perfect State Transfer on Oriented Graphs, arXiv:2002.04666v2 (2020), Linear Algebra and its Applications 604 (2020), 278–292, DOI 10.1016/j.laa.2020.06.025. §8, p. 16, second bullet in arXiv v2. Sections 1–3 and 6 define the adjacency, phase, switching and minimum-period conventions.

## Definitions and assumptions

    The graph is finite, simple and unweighted, with each edge given one direction. Its real skew adjacency matrix $A$ has zero diagonal, $A_{ij}=1$ for an arc $i\to j$, $A_{ji}=-1$ for that arc, and zero entries for nonadjacent vertices. Put $U(t)=\exp(tA)$. Perfect state transfer from $a$ to $b$ at $t$ means $U(t)e_a=\pm e_b$, equivalently $|U(t)_{ba}|=1$, using standard coordinate vectors $e_a,e_b$.
    
    The period $T$ is the least positive $t$ with $U(t)e_a=\pm e_a$. The first transfer time $\tau$ is the least positive $t$ with $U(t)e_a=\pm e_b$ for the specified ordered pair of distinct vertices. Thus $r=\tau/T$. Both return signs are allowed.
    
    A switching automorphism is a signed permutation matrix $P$ satisfying $P^{\mathsf T}AP=A$. Equivalently, $Pe_i=s_i e_{\sigma(i)}$ for a permutation $\sigma$ of the vertices and signs $s_i\in\{1,-1\}$ with $A_{ij}=s_i s_j A_{\sigma(i),\sigma(j)}$ for all $i,j$. The hypothesis excludes every such matrix with $\sigma(a)=b$. The graph order and the size of the transfer class may vary. Vertex periodicity is the relevant period condition.
