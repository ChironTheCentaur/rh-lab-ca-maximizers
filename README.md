# Colossally abundant numbers in Lean 4: consecutive ratios are primes or semiprimes, and at most four maximizers of σ(n)/n^{1+ε} (formal-conjectures' statements)

Author: Sky ([@ChironTheCentaur](https://github.com/ChironTheCentaur)). Standalone package, 2026-11-26.

> **AI disclosure.** The Lean proofs written for this package were written with AI assistance (Claude, by Anthropic),
> under the author's direction. The result is listed only because the Lean kernel checks it here and `#print axioms`
> shows nothing beyond Lean's three standard axioms (`propext`, `Classical.choice`, `Quot.sound`).

## The theorems

Alaoglu and Erdős (1944), with the six exponentials theorem (Lang 1966, Ramachandra 1968):

1. For each ε > 0, at most four integers n > 1 maximize σ(n)/n^{1+ε}.
2. If m < n are consecutive (Alaoglu–Erdős) colossally abundant numbers, then n/m is a prime or a product of two
   distinct primes.

```lean
open scoped ArithmeticFunction.sigma

theorem CARatiosFC.encard_colossallyAbundant_maximizers_le_four (ε : ℝ) (hε : 0 < ε) :
    Set.encard {n : ℕ | 1 < n ∧ ∀ k : ℕ, 1 < k →
      (σ 1 k : ℝ) / (k : ℝ) ^ (1 + ε) ≤ (σ 1 n : ℝ) / (n : ℝ) ^ (1 + ε)} ≤ 4

theorem CARatiosFC.alaoglu_erdos_prime_or_semiprime_ratio (m n : ℕ)
    (h : AreConsecutiveAlaogluErdosColossallyAbundant m n) :
    (∃ p : ℕ, p.Prime ∧ n = p * m) ∨
      ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p ≠ q ∧ n = p * q * m
```

These statements and the four definitions in `CARatiosFC/Defs.lean` are, token for token, those of
`ColossallyAbundantNumber.encard_colossallyAbundant_maximizers_le_four`,
`ColossallyAbundantNumber.alaoglu_erdos_prime_or_semiprime_ratio` and their file in google-deepmind/formal-conjectures
(`FormalConjectures/Wikipedia/ColossallyAbundantNumber.lean`, commit `ea8e3e19`, both category research solved, where
the proofs are `sorry`), under the same `open` line. formal-conjectures is on another Lean toolchain and cannot be
imported, so the statements are checked by text (`controls/ca_ratios_fc_fidelity.py`). No hypothesis: no RH, no GRH.

Proof (`CARatiosFC/`): g(n) = σ(n)/n^{1+ε} is multiplicative, so its maximizers are products of per-prime maximizing
exponents; each prime has one maximizing exponent, or two on a tie, and a tie forces p^ε to be rational. Three primes
cannot tie at once: if p^ε, q^ε, r^ε are all rational then ε is an integer (six exponentials applied to (1, ε) and
(log p, log q, log r)), which a tie excludes. So at most two primes tie and there are at most 2 × 2 = 4 maximizers.
FC's version maximizes over k > 1 only; when g(2) < 1 the only candidate is 2. For the ratio theorem
(`CARatiosFC/Ratio.lean`), the maximizing exponent of p drops exactly at ε = log_p(p + 1/σ(p^a)) − 1; at the least
such threshold between consecutive m < n the least maximizer is m itself, and n/m is squarefree on the at most two
tied primes.

**The six exponentials theorem is not ours.** `SixExponentials.lean` and `SixExponentials/Basic/` are Carlo Perassi's
formalization, copied byte for byte from [carlok/six-exponentials-lean](https://github.com/carlok/six-exponentials-lean)
at `b42d65be` (Apache-2.0; `sha256sum -c vendor/SHA256SUMS` checks the bytes). The rest, about 1,100 lines in
`CARatiosFC/`, is ours.

## Other Lean work we know of (searched 2026-11-26)

| where | what it has |
|---|---|
| google-deepmind/formal-conjectures `Wikipedia/ColossallyAbundantNumber.lean` | the statement, proof `sorry`, no `formal_proof` link |
| carlok/six-exponentials-lean, LeanPool/lean-pool `SixExponentials` | the six exponentials theorem (used here), nothing on σ |
| this package | formal-conjectures' exact statements, proved |

Searched by GitHub code search (default branches only) and formal-conjectures' PR list. "None found" is a search
result with those limits, not proof that nothing exists.

## What is in the package

The import closure of the result, 18 modules (2549 lines of Lean) under their original module names.
Only Mathlib (pinned at `56a005855ea17e0b0958f73ec801ae140b0a1679`) is fetched at build time. Source commit: `67aa43fce6767e51d031cd1bbd3d07297e16d714`.

## Verify it

```
python3 check.py
```

It runs `lake exe cache get` and `lake build` (every module), then:

* `AxiomAudit.lean`: 37 `#print axioms` lines. PASS needs every one to report only standard axioms, and the
  set of reported names to equal the set listed.
* `PlantedSorry.lean`: a planted `sorry` that the audit must report as `sorryAx`, so the audit is shown able to fail.
* `controls/MaximizersPlant.lean`, `controls/LocalPlant.lean`, `controls/RatioPlant.lean`: false or overstrong variants
  (a bound of 3, "the ratio is always a prime", a missing hypothesis, a non-strict threshold) that must fail at exactly lines 5, 7 and 9, beside true statements, which must be
  accepted.
* `MANIFEST.sha256`: every checked file hashes to the shipped bytes.

It writes `CHECK_RESULT.json` and exits 0 only on PASS.

On Windows, clone with `git clone -c core.autocrlf=false ...` when checking a pinned older commit; `main` carries a
.gitattributes that keeps exact bytes.

Statement fidelity against formal-conjectures itself (needs a clone of it):

```
git clone https://github.com/google-deepmind/formal-conjectures FC
git -C FC checkout ea8e3e198ded6fc73efb7f5653b74b28ac4ae1a8
python3 -I controls/ca_ratios_fc_fidelity.py FC --self-test
```
