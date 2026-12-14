import Mathlib

open scoped BigOperators

abbrev WuSurplusSix.Weights (n : ℕ) := Fin n → Fin (n + 6) → ℕ
abbrev WuSurplusSix.Allocation (n : ℕ) := Fin (n + 6) → Fin n

def WuSurplusSix.bundle {n : ℕ} (owner : WuSurplusSix.Allocation n) (agent : Fin n) :
    Finset (Fin (n + 6)) :=
  Finset.univ.filter fun good => owner good = agent

def WuSurplusSix.value {n : ℕ} (weights : WuSurplusSix.Weights n) (agent : Fin n)
    (goods : Finset (Fin (n + 6))) : ℕ :=
  ∑ good ∈ goods, weights agent good

def WuSurplusSix.hasCutAtMost {n : ℕ} (weights : WuSurplusSix.Weights n) (q : ℚ)
    (owner : WuSurplusSix.Allocation n) : Prop :=
  ∃ i j : Fin n, ∃ part : Finset (Fin (n + 6)),
    let pool := WuSurplusSix.bundle owner i ∪ WuSurplusSix.bundle owner j
    let cutValue := min (WuSurplusSix.value weights i part)
      (WuSurplusSix.value weights i (pool \ part))
    i ≠ j ∧ part ⊆ pool ∧ 0 < cutValue ∧
      (WuSurplusSix.value weights i (WuSurplusSix.bundle owner i) : ℚ) ≤ q * (cutValue : ℚ)

def WuSurplusSix.malekBarrier : ℚ := 73418961428898171 / 74384579640240188

/-- A strict uniform improvement of the surplus-six PMMS bound in Section 6, item 2. -/
def wishpool_target_prop : Prop :=
  ∃ q : ℚ, 0 ≤ q ∧ q < WuSurplusSix.malekBarrier ∧
    ∀ n : ℕ, 3 ≤ n →
      ∃ weights : WuSurplusSix.Weights n,
        (∀ i g, 0 < weights i g) ∧
        ∀ owner : WuSurplusSix.Allocation n, WuSurplusSix.hasCutAtMost weights q owner
