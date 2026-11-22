# Proofs for acd.pl

**Notation.** For a state x, the *anti-compression lift* of size N+1 is
L_N(x) = (1, x, x², …, x^N). A *linear read-out* is a coefficient vector C,
and the model output is ⟨C, L_N(x)⟩ = Σ cₖ xᵏ. The **Anti-Compression
Dimension (ACD)** is the least lift size (N+1) whose linear read-out does the
job. All quantities are exact rationals.

---

## Definition 1: Approximation ACD

For f ∈ {exp, sin, cos, geom}, radius R > 0 and tolerance ε > 0:

ACD(f, R, ε) = min { N+1 : B_f(R, N) ≤ ε }

Here B_f is the certified remainder bound in `remainder_bound/4`:

| f | B_f(R, N) | Domain |
|---|---|---|
| exp | 3^⌈R⌉ · R^(N+1) / (N+1)! | R > 0 |
| sin, cos | R^(N+1) / (N+1)! | R > 0 |
| geom = 1/(1−x) | R^(N+1) / (1−R) | 0 < R < 1 |

## Definition 2: Simulation ACD

For a polynomial map p and a step count k ≥ 0:

ACD_dyn(p, k) = min { D : ∃C, ∀x. pᵏ(x) = ⟨C, L_{D−1}(x)⟩ }

Here pᵏ means p composed with itself k times, and p⁰ = id. The case D = 0
means the empty read-out, which equals 0.

---

## Theorem 1 (lift dimension)
`lift(X, N, Ys)` gives |Ys| = N+1 and Ys[i] = X^i.

*Proof.* By induction on N−I in `lift_/5`. The invariant is P = X^I. It holds
at the start (I = 0, P = 1), and each step multiplies P by X and increments I.
The loop stops after I = N, so exactly N+1 elements are produced. ∎

## Theorem 2 (soundness of the approximation read-out)
Let N = ACD(f, R, ε) − 1, and let C be the Taylor coefficients of f at 0 up
to degree N. Then |f(x) − ⟨C, L_N(x)⟩| ≤ ε for all |x| ≤ R.

*Proof.* ⟨C, L_N(x)⟩ = T_N(x), the degree-N Taylor polynomial. Consider each
function in turn.

- **exp.** By the Lagrange remainder, |eˣ − T_N(x)| = e^ξ |x|^(N+1)/(N+1)!
  for some |ξ| ≤ R. Since e < 3, e^ξ ≤ e^R ≤ 3^⌈R⌉. So the error is at most
  B_exp(R, N).
- **sin, cos.** Every derivative is bounded by 1 in absolute value, so the
  Lagrange remainder is at most R^(N+1)/(N+1)!.
- **geom.** 1/(1−x) − Σ_{k≤N} xᵏ = x^(N+1)/(1−x) exactly. For |x| ≤ R < 1,
  its absolute value is at most R^(N+1)/(1−R).

In every case the error is at most B_f(R, N), and B_f(R, N) ≤ ε by the choice
of N. ∎

## Theorem 3 (termination and minimality of `acd/4`)
`acd/4` terminates, and it returns the least N+1 with B_f(R, N) ≤ ε.

*Proof.* **Termination:** R^(N+1)/(N+1)! → 0 because factorials outgrow
powers, and R^(N+1) → 0 when R < 1. So some N satisfies B ≤ ε. **Minimality:**
`between(0, inf, N)` enumerates N in increasing order, and `once/1` commits to
the first N that passes the test. Every smaller N was tried and failed. ∎

*Caveat (stated honestly).* The result is minimal **with respect to the
certified bound**. The true least degree for error ≤ ε can be smaller,
because the bound is not tight and Chebyshev or minimax fits beat Taylor. So
ACD(f, R, ε) is a certified **upper bound** on the true approximation ACD.

## Theorem 4 (exactness of the simulation read-out)
Let C be the coefficient list of pᵏ. Then ⟨C, L_{deg pᵏ}(x₀)⟩ = pᵏ(x₀) = x_k,
the k-th state of x_{j+1} = p(x_j). This is what
`simulate_lifted = simulate_direct` checks.

*Proof.* `poly_compose(P, Q, R)` computes P(Q(x)) by Horner's rule:
a₀ + Q·(a₁ + Q·(…)). This is correct by induction on the length of P, using
the correctness of `poly_add/3` and `poly_mul/3`. The `poly_mul/3` identity is
(a + x·A)·B = a·B + x·(A·B). Next, `iterate_/3` builds p⁰ = x, then
pᵏ = p ∘ p^(k−1), which equals pᵏ by induction on k. Finally, evaluating a
polynomial equals the dot product of its coefficients with L_N(x₀) (Theorem 1).
Iterating p directly gives the same value by the definition of composition. ∎

## Theorem 5 (closed form: anti-compression cost is exponential)
Let d = deg p. Then:

| Case | ACD_dyn(p, k) |
|---|---|
| k = 0 | 2 |
| k ≥ 1, d ≥ 1 | dᵏ + 1 |
| k ≥ 1, d = 0 (non-zero constant) | 1 |
| k ≥ 1, p ≡ 0 | 0 |

*Proof.*

- **Upper bound.** By Theorem 4, a lift of size deg(pᵏ) + 1 suffices.
- **Lower bound.** Over ℚ, the monomials 1, x, …, x^m are linearly
  independent as functions, because a non-zero polynomial has finitely many
  roots. So a polynomial of degree m equals no linear combination of lower
  monomials. Hence ACD_dyn(p, k) = deg(pᵏ) + 1 exactly.
- **Degree.** If deg q ≥ 1, the leading term of p(q(x)) is
  a_d · (b_m x^m)^d = a_d b_m^d x^(dm), with a non-zero coefficient (ℚ is a
  field). So deg(p ∘ q) = d · deg q. By induction, deg pᵏ = dᵏ for d ≥ 1.
- **Degenerate cases.** For d = 0, pᵏ = p is a non-zero constant of degree 0.
  For p ≡ 0, pᵏ ≡ 0, which has degree −1 by convention. For k = 0, p⁰ = x has
  degree 1.

∎

**Corollary (limits of the hypothesis).** Exact anti-compression of non-linear
dynamics always works in principle (Theorem 4). For d ≥ 2, however, the
dimension grows like dᵏ. For example, the logistic map x ↦ ax(1−x) needs
2ᵏ + 1 dimensions for k exact steps. Affine maps (d = 1) stay at dimension 2
forever. This proves, in miniature, the "cost" objection: modelling "in a
dimensional unit" is possible, but the unit's size can explode.

---

## Verification
- `tests.pl` holds 200 input/output pairs, all re-derived by an independent
  exact Python reference (`scripts/gen.py`) before they were written:
  - 30 `lift` checks (Theorem 1)
  - 60 `acd` values, each with minimality re-checked (Theorem 3)
  - 40 soundness checks at the boundary and interior points (Theorem 2)
  - 40 `acd_dyn` checks, computed and closed form (Theorem 5)
  - 30 lifted vs direct simulations (Theorem 4)
- Run them with `swipl run_tests.pl`.
