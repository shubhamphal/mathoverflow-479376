module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.LinearAlgebra.AffineSpace.AffineEquiv

@[expose] public section

namespace Mathoverflow479376

/-- The Euclidean plane `ℝ²`. -/
abbrev Plane := EuclideanSpace ℝ (Fin 2)

/-- A planar convex body: convex, compact, and with nonempty interior. -/
def IsConvexBody (K : Set Plane) : Prop :=
  Convex ℝ K ∧ IsCompact K ∧ (interior K).Nonempty

/-- An ellipse here includes its interior and boundary. -/
def IsEllipse (E : Set Plane) : Prop :=
  ∃ e : Plane ≃ᵃ[ℝ] Plane, E = e '' Metric.closedBall (0 : Plane) 1

/-- No ellipse is sandwiched between `K` and `L`. -/
def HasNoEllipseBetween (K L : Set Plane) : Prop :=
  ¬ ∃ E : Set Plane, IsEllipse E ∧ K ⊆ E ∧ E ⊆ L

/-- Central symmetry with respect to the origin. -/
def IsOriginSymmetric (K : Set Plane) : Prop :=
  ∀ x : Plane, x ∈ K ↔ -x ∈ K

/-- MathOverflow 479376 (Guillaume Aubrun, 2024): both the general affine and origin-symmetric
invertible linear ellipse-free placement theorems for planar convex bodies. -/
theorem mathoverflow_479376 :
    (∀ K L : Set Plane, IsConvexBody K → IsConvexBody L → ¬ IsEllipse K → ¬ IsEllipse L →
      ∃ e : Plane ≃ᵃ[ℝ] Plane, e '' K ⊆ L ∧ HasNoEllipseBetween (e '' K) L) ∧
    (∀ K L : Set Plane, IsConvexBody K → IsConvexBody L → ¬ IsEllipse K → ¬ IsEllipse L →
      IsOriginSymmetric K → IsOriginSymmetric L →
      ∃ e : Plane ≃ₗ[ℝ] Plane, e '' K ⊆ L ∧ HasNoEllipseBetween (e '' K) L) := by
  sorry

/-- General affine case of MathOverflow 479376. -/
theorem mathoverflow_479376_affine (K L : Set Plane)
    (hK : IsConvexBody K) (hL : IsConvexBody L) (hKe : ¬ IsEllipse K) (hLe : ¬ IsEllipse L) :
    ∃ e : Plane ≃ᵃ[ℝ] Plane, e '' K ⊆ L ∧ HasNoEllipseBetween (e '' K) L := by
  sorry

/-- Origin-symmetric linear case of MathOverflow 479376 (and Conjecture 5.5 of Aubrun and
Müller-Hermes, *J. Funct. Anal.* 289, 2025). -/
theorem mathoverflow_479376_symmetric (K L : Set Plane)
    (hK : IsConvexBody K) (hL : IsConvexBody L) (hKe : ¬ IsEllipse K) (hLe : ¬ IsEllipse L)
    (hKs : IsOriginSymmetric K) (hLs : IsOriginSymmetric L) :
    ∃ e : Plane ≃ₗ[ℝ] Plane, e '' K ⊆ L ∧ HasNoEllipseBetween (e '' K) L := by
  sorry

end Mathoverflow479376
