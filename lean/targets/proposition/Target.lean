import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 4 ≤ n → ¬ Nat.Prime n →
    ∀ (q : ℕ), Nat.Prime q →
      (q : ℤ) ∣ Matrix.det
        ((fun i j => (Int.gcd (((i.val : ℤ) + 1) - ((j.val : ℤ) + 1)) (n : ℤ) : ℤ)) :
          Matrix (Fin n) (Fin n) ℤ) →
      q < n
