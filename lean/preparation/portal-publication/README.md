# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is the optimal three-qubit W-state PPT measurement separable?

## Original statement

    On $(\mathbb C^2)^{\otimes 3}$ with ordered computational basis $|abc\rangle$, define
    
    $$
    |W_3\rangle=\frac{|100\rangle+|010\rangle+|001\rangle}{\sqrt{3}},
    \qquad
    |\overline{W}_3\rangle=\frac{|011\rangle+|101\rangle+|110\rangle}{\sqrt{3}}.
    $$
    
    Let $P_j$ be the projector onto the span of the basis vectors with exactly $j$ ones, for $j=1,2$. Set
    
    $$
    \begin{aligned}
    Q_1&=|W_3\rangle\langle W_3|,&
    Q_2&=|\overline{W}_3\rangle\langle\overline{W}_3|,\\
    Q_3&=P_1-Q_1,& Q_4&=P_2-Q_2,\\
    Q_5&=|000\rangle\langle 000|,& Q_6&=|111\rangle\langle 111|.
    \end{aligned}
    $$
    
    The paper gives the two-outcome PPT measurement $(M',I-M')$ with
    
    $$
    M'=Q_1+\tfrac{1}{2} Q_2+0Q_3+0Q_4+\tfrac{2}{3} Q_5+\tfrac{1}{12}Q_6.
    $$
    
    Does $(M',I-M')$ belong to the class of separable measurements (SEP)? Equivalently, are $M'$ and $I-M'$ both fully separable across the three individual qubits?

## Source or original work

    Leonardo Rossetti, Stefano Mancini, Andreas Winter and Joseph Schindler, Observational entropy of quantum correlations and entanglement, arXiv:2510.10058v1 (11 October 2025). § X, “4. W states”, printed and PDF p. 23, left column, the paragraph following Eq. (83) ending “leaving open the question of whether (M′, 𝟙 − M′) belongs to the SEP class.” See also Definition 16 and Eq. (35), p. 10, Eq. (62), p. 17, and the definitions of the projectors on pp. 21–22.

## Definitions and assumptions

    $I$ is the identity on the three-qubit space. An effect is fully separable if it is a nonnegative real multiple of a finite convex combination of $\sigma_{j,1}\otimes\sigma_{j,2}\otimes\sigma_{j,3}$, where each $\sigma_{j,i}$ is a positive semidefinite one-qubit density matrix of trace one. The two effects may have different coefficients and decompositions. This is equivalent to the finite sums of positive product operators in Eq. (62).
