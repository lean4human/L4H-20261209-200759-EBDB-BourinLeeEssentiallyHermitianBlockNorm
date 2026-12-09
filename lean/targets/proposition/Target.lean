import Mathlib

open Matrix
open scoped Matrix.Norms.L2Operator ComplexOrder MatrixOrder

/-- Bourin and Lee, arXiv:2111.15180v1, Conjecture 3.3. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 1 ≤ n → ∀ X : Matrix (Fin n) (Fin n) ℂ,
    (∀ A B : Matrix (Fin n) (Fin n) ℂ,
      (Matrix.fromBlocks A X Xᴴ B).PosSemidef →
        ‖Matrix.fromBlocks A X Xᴴ B‖ ≤ ‖A + B‖) →
    ∃ (α β : ℂ) (H : Matrix (Fin n) (Fin n) ℂ),
      H.IsHermitian ∧ X = α • H + β • 1
