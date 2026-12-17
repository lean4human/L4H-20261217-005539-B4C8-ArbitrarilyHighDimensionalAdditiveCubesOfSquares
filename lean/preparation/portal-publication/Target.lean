import Mathlib

def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 0 < d →
    ∃ (a : ℤ) (b : Fin d → ℤ),
      0 < a ∧
      (∀ i : Fin d, 0 < b i) ∧
      Function.Injective (fun I : Finset (Fin d) => Finset.sum I b) ∧
      ∀ I : Finset (Fin d), IsSquare (a + Finset.sum I b)
