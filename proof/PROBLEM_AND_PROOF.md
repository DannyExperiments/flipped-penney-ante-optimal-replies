# Q2598: Four possible replies in the flipped Penney-Ante game

**Theorem.** Fix n≥3 and the first player's binary word A=a_1...a_n. In the flipped game, every optimal legal reply belongs to {0^n,1^n,a_2...a_n0,a_2...a_n1} minus {A}. In fact every legal reply outside this set is strictly worse than the constant reply whose bit differs from a_1.

## Source and setup

Reed Phillips and A. J. Hildebrand, *The Number of Optimal Strategies in the Penney-Ante Game*, Integers 21 (2021), #A27, [final §7, Conjecture 7.3 and (7.6), printed/PDF p. 25](https://math.colgate.edu/~integers/v27/v27.pdf#page=25). Exact identifying quote: “the best response strings for Player II in the flipped Penney-Ante game are one or more of the following four strings”. The four are listed in the theorem above with 0,1 standing for H,T, and any illegal equal reply excluded. The latest identified author version [arXiv:2107.06952v1](https://arxiv.org/pdf/2107.06952v1#page=26) also states the conjecture, on printed/PDF p. 26. [Pinned catalog](https://github.com/10m-u/open-problems-catalog/blob/ca8d4d44ba3db527f19f28928c240168f545ecfe/problems/game_theory/foundations-zero-sum-matrix-games.md#q2598).

Players choose distinct length-n words and toss an independent fair coin repeatedly until one word occurs. In the flipped game the owner of the word that has not occurred wins. Let C(U,V) sum 2^k over lengths k≥1 for which the length-k suffix of U equals the length-k prefix of V. The factor 2 relative to the source's convention cancels. [Conway's formula, final Proposition 2.3, p. 9](https://math.colgate.edu/~integers/v27/v27.pdf#page=9) says that the odds for Player II in the flipped game are

    R(B) = (C(B,B) − C(B,A))/(C(A,A) − C(A,B)).

Maximizing the odds is equivalent to maximizing the win probability.

## Proof

Put N=2^n and X=C(A,A)≥N. Let B_* be the constant word whose bit differs from the first bit of A. It is legal and C(B_*,A)=0. Since C(B_*,B_*)=2N−2 and the denominator is positive, its odds are at least (2N−2)/X.

Consider a legal B outside the claimed set. Then B is nonconstant and no overlap from A to B has length n−1 or n. Set b=C(B,B)−N and e=C(A,B). Its odds are at most (N+b)/(X−e) because C(B,A)≥0. We claim b+2e≤N−2. This suffices: the cross-multiplied difference of the lower bound for B_* and the upper bound for B is

    (2N−2)(X−e) − X(N+b)
      = X(N−2−b) − (2N−2)e
      ≥ 2e.

If e>0 the comparison is strict. If e=0, nonconstant B cannot have a border of length n−1 (that would give period 1), and hence b≤N/2−2<N−2, which again makes the comparison strict.

We prove the claim by cases.

1. **No overlap of length n−2.** Then e≤Σ_(k=1)^(n−3)2^k=N/4−2 (the sum is zero at n=3), and b≤N/2−2 by nonconstancy. Thus b+2e≤N−6.
2. **There is an overlap of length n−2, and its word W is constant.** Here W is both the suffix of A and the prefix of B. Every k=1,...,n−2 is an overlap, so e=N/2−2. The last two bits of B cannot both be the bit of W, by nonconstancy, so there is no constant suffix in that bit of length 2 or greater. All prefixes of B of lengths ≤n−2 are constant in that bit. Since there is no border of length n−1 either, b≤2. Thus b+2e≤N−2.
3. **There is an overlap of length n−2 and W is nonconstant.** Then n≥4. There is no length-(n−3) overlap: it would be a border of W of length |W|−1 and force W constant. Hence e≤N/4+N/8−2. If B has no border of length n−2, b≤N/4−2 and b+2e≤N−6. Otherwise B has period 2 and, being nonconstant and binary, is alternating. The matched lengths from A to B are the length n−2 and the proper border lengths of W, since the shorter overlaps compare a suffix and prefix of W. Both e and b now sum exactly over lengths n−2,n−4,... down to the last positive such length r (r=1 or 2). Thus b=e=(N−2^r)/3 and b+2e=N−2^r≤N−2.

In all cases the legal noncandidate is strictly dominated by B_*. This proves the assertion about *all* optimal replies, not just existence of an optimum within the proposed set.
