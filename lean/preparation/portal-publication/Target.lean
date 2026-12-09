import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Combinatorics.SimpleGraph.LapMatrix
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.LinearAlgebra.Matrix.Hadamard

open Matrix Finset
open scoped BigOperators Matrix

/-- The orthogonal projector onto the full real Laplacian eigenspace at `θ`. -/
private noncomputable def laplacianProjector {n : ℕ} (G : SimpleGraph (Fin n))
    [DecidableRel G.Adj] (θ : ℝ) : Matrix (Fin n) (Fin n) ℝ := by
  classical
  let hL := G.isHermitian_lapMatrix ℝ
  exact ∑ i with hL.eigenvalues i = θ,
    vecMulVec ⇑(hL.eigenvectorBasis i) ⇑(hL.eigenvectorBasis i)

/-- The trace of the average mixing matrix of the Laplacian quantum walk. -/
private noncomputable def laplacianLaziness {n : ℕ} (G : SimpleGraph (Fin n))
    [DecidableRel G.Adj] : ℝ := by
  classical
  let A := G.lapMatrix ℝ
  let hA : A.IsHermitian := G.isHermitian_lapMatrix ℝ
  exact Matrix.trace (∑ θ ∈ univ.image hA.eigenvalues,
    laplacianProjector G θ ⊙ laplacianProjector G θ)

/-- For `n ≥ 4`, the two centers are `n - 3` and `n - 2`. The first has
`n - 3` leaves, and the second has the single leaf `n - 1`. -/
private def unbalancedDoubleStar (n : ℕ) : SimpleGraph (Fin n) :=
  SimpleGraph.fromRel fun i j =>
    (i.val < n - 3 ∧ j.val = n - 3) ∨
    (i.val = n - 3 ∧ j.val = n - 2) ∨
    (i.val = n - 2 ∧ j.val = n - 1)

private instance unbalancedDoubleStarDecidable (n : ℕ) :
    DecidableRel (unbalancedDoubleStar n).Adj := by
  unfold unbalancedDoubleStar
  infer_instance

/-- Mohan, Tamon, Xu and Zhan, arXiv:2608.20739v1, §8(i). -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 4 ≤ n → ∀ (G : SimpleGraph (Fin n)) [DecidableRel G.Adj],
    G.Connected → Gᶜ.Connected → laplacianLaziness G ≤ laplacianLaziness (unbalancedDoubleStar n)
