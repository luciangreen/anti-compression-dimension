# ACD: Anti-Compression Dimension

**Hypothesis (refined).** A system can be modelled by *lifting* its state into
more dimensions (anti-compression), so that its behaviour becomes a linear
read-out of the lifted state. The **Anti-Compression Dimension** is the
smallest lift that works:

- **ACD(f, R, ε):** the least lift size whose linear read-out approximates f
  to within ε on [−R, R], with a certified bound.
- **ACD_dyn(p, k):** the least lift size whose single linear read-out
  reproduces k steps of x ↦ p(x) exactly.

**Main results** (proved in [PROOFS.md](PROOFS.md)):

1. Lifting gives sound, certified approximations, and `acd/4` returns the
   least dimension under the bound.
2. Lifting simulates polynomial dynamics *exactly*.
3. The cost is ACD_dyn = dᵏ + 1. That is constant for affine maps and
   exponential for non-linear ones.

So the hypothesis holds in principle, with a precisely measured price.

## Usage (SWI-Prolog ≥ 8.2, with GMP)

```prolog
?- use_module(acd).
?- acd(exp, 1, 1/1000000, D).                   % D = 10
?- acd_model(sin, 1, 1/100, D, Cs).             % dimension and read-out
?- acd_dyn([0,0,1], 4, D).                      % x -> x^2, 4 steps: D = 17
?- simulate_lifted([1,0,-1], 3, 1/2, Y).        % exact, same as simulate_direct/4
```

## Files

| File | Contents |
|---|---|
| `acd.pl` | the library (exact rational arithmetic) |
| `PROOFS.md` | definitions and Theorems 1–5 with proofs |
| `tests.pl` | 200 input/output pairs; run with `swipl run_tests.pl` |
| `scripts/gen.py` | independent exact Python reference that generated and checked every expected value |
