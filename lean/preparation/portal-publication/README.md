# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hamiltonian paths in associated Mersenne graphs (Wei–Yang, Question 6.1)

## Original statement

    Determine exactly which $n\ge 0$ give an associated Mersenne graph $\mathcal M_n$ with a Hamiltonian path. Give a uniform criterion on $n$ and prove both directions.
    
    The proposed classification for the Lean target is
    $$
    \mathcal M_n\text{ has a Hamiltonian path}\quad\Longleftrightarrow\quad
    n\bmod 12\in\{0,1,2,5,10\}.
    $$
    Vertex-weight parity and the cycle through the longest single-run vertices give the necessary direction. The sufficient direction asks for a path for every length in the five residue classes.

## Source or original work

    Jianxin Wei and Yujun Yang, Associated Mersenne graphs, arXiv:2407.08237v1 (11 July 2024), §6, Question 6.1, p. 17. This entry takes the Hamiltonian-path clause. The residue criterion is proposed for this entry. The cited motivation is Ömer Eğecioğlu and Vesna Iršič’s work on Hamiltonian paths and their cycle conjecture for Fibonacci-run graphs.

## Definitions and assumptions

    The vertices are binary words of length $n$ with labelled positions in cyclic order. Each maximal nonempty run of ones is immediately followed by a strictly longer run of zeros. Distinct words obtained by rotating the positions are distinct vertices. Two words are adjacent when their Hamming distance is one. At length zero use the empty-word convention of §1. The all-zero word is allowed at every length and the all-one word is excluded at positive lengths. A Hamiltonian path visits every vertex exactly once, including the length-zero path in a singleton graph.
