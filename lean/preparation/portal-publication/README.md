# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kagey’s Conjecture 5.1 on the expected first letter of a permutation with a fixed inversion number

## Original statement

    For natural numbers k and n with n > k, take a uniform random permutation π of {1,…,n} conditioned on having exactly k inversions. The expected value of its first letter π(1) equals M(n+1,k)/M(n,k), where M(m,k) counts the permutations of {1,…,m} having exactly k inversions.

## Source or original work

    Peter Kagey, Expected value of letters of permutations with a given number of k-cycles, arXiv:2112.05281v1, submitted 10 December 2021, §5.2 (Mahonian statistics), Conjecture 5.1, p. 20.

## Definitions and assumptions

    Write a permutation in one-line notation using letters 1 through n. An inversion is a pair of positions i < j with π(i) > π(j). The conditional law is uniform on the inversion fiber. For 0 ≤ k < n this fiber is nonempty: moving k+1 to the front of the increasing word creates exactly k inversions.
