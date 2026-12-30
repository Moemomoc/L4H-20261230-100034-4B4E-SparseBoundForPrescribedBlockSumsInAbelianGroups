import Mathlib

open scoped BigOperators

def levBlockSize {n r : ℕ} (B : Fin n → Fin (r + 1)) (i : Fin (r + 1)) : ℕ :=
  (Finset.univ.filter fun j => B j = i).card

noncomputable def levBlockProb (G : Type) [AddCommGroup G] [Fintype G] [DecidableEq G] {r : ℕ}
    (B : Fin (Fintype.card G) → Fin (r + 1)) (R : Fin (r + 1)) (u : Fin (r + 1) → G) : ℝ :=
  (((Finset.univ : Finset (Fin (Fintype.card G) ≃ G)).filter fun σ =>
      ∀ i : Fin (r + 1), i ≠ R →
        (∑ j : Fin (Fintype.card G), if B j = i then σ j else 0) = u i).card : ℝ) /
    (Nat.factorial (Fintype.card G) : ℝ)

def wishpool_target_prop : Prop :=
  ∀ (G : Type) [AddCommGroup G] [Fintype G] [DecidableEq G] (r : ℕ)
    (B : Fin (Fintype.card G) → Fin (r + 1)) (R : Fin (r + 1)) (u : Fin (r + 1) → G),
    (∀ i, 0 < levBlockSize B i) →
    (∀ i, levBlockSize B i ≤ levBlockSize B R) →
    levBlockProb G B R u ≤ 1 / ((levBlockSize B R : ℝ) + 1) ^ r ∧
    1 / ((levBlockSize B R : ℝ) + 1) ^ r ≤
      (((r : ℝ) + 1) / (Fintype.card G : ℝ)) ^ r
