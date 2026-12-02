/-
Copyright 2025-2026 The Formal Conjectures Authors.
Copyright 2026 Skyler Niedzielski.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib

/-!
# Challenge: Alaoglu–Erdős Theorems on Colossally Abundant Numbers

Verbatim statements from `google-deepmind/formal-conjectures`
(`FormalConjectures/Wikipedia/ColossallyAbundantNumber.lean`).
-/

@[expose] public section

namespace ColossallyAbundantNumber

open scoped ArithmeticFunction.sigma

/-- `IsColossallyAbundant n` holds when `n > 1` maximizes `σ₁(k) / k^(1+ε)` across all `k > 1`
at some real exponent `ε > 0`. -/
def IsColossallyAbundant (n : ℕ) : Prop :=
  1 < n ∧ ∃ ε : ℝ, 0 < ε ∧
    ∀ k : ℕ, 1 < k →
      (σ 1 k : ℝ) / (k : ℝ) ^ (1 + ε) ≤ (σ 1 n : ℝ) / (n : ℝ) ^ (1 + ε)

/-- `IsAlaogluErdosColossallyAbundant n` holds when `n > 1` is the least maximizer of
`σ₁(m) / m^(1+ε)` at some `ε > 0`. -/
def IsAlaogluErdosColossallyAbundant (n : ℕ) : Prop :=
  1 < n ∧ ∃ ε : ℝ, 0 < ε ∧
    (∀ m : ℕ, 1 ≤ m → m < n →
      (σ 1 m : ℝ) / (m : ℝ) ^ (1 + ε) < (σ 1 n : ℝ) / (n : ℝ) ^ (1 + ε)) ∧
    (∀ m : ℕ, n < m →
      (σ 1 m : ℝ) / (m : ℝ) ^ (1 + ε) ≤ (σ 1 n : ℝ) / (n : ℝ) ^ (1 + ε))

/-- `AreConsecutiveAlaogluErdosColossallyAbundant m n` holds when `m < n` both satisfy
`IsAlaogluErdosColossallyAbundant` and no integer strictly between them does. -/
def AreConsecutiveAlaogluErdosColossallyAbundant (m n : ℕ) : Prop :=
  m < n ∧ IsAlaogluErdosColossallyAbundant m ∧ IsAlaogluErdosColossallyAbundant n ∧
    ∀ k : ℕ, m < k → k < n → ¬ IsAlaogluErdosColossallyAbundant k

/-- Infinitely many integers satisfy `IsColossallyAbundant` [AE44]. -/
theorem infinite_colossallyAbundant :
    {n : ℕ | IsColossallyAbundant n}.Infinite := by
  sorry

/-- Unconditional prime-or-squarefree-semiprime ratio theorem [AE44, p. 455]. -/
theorem alaoglu_erdos_prime_or_semiprime_ratio (m n : ℕ)
    (h : AreConsecutiveAlaogluErdosColossallyAbundant m n) :
    (∃ p : ℕ, p.Prime ∧ n = p * m) ∨
      ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p ≠ q ∧ n = p * q * m := by
  sorry

/-- By the six exponentials theorem [La66, Ra68], for each `ε > 0`, at most four integers
`n > 1` simultaneously maximize `σ₁(n) / n^(1+ε)` [AE44, EN75]. -/
theorem encard_colossallyAbundant_maximizers_le_four (ε : ℝ) (hε : 0 < ε) :
    Set.encard {n : ℕ | 1 < n ∧ ∀ k : ℕ, 1 < k →
      (σ 1 k : ℝ) / (k : ℝ) ^ (1 + ε) ≤ (σ 1 n : ℝ) / (n : ℝ) ^ (1 + ε)} ≤ 4 := by
  sorry

end ColossallyAbundantNumber
