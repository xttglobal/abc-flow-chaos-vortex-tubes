/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMExactCanonicalTwist
import ABCFlow.EllipticSpectralGaps

/-! The positive square-root branch used by the finite evaluator is exactly
its actual oriented elliptic multiplier when the upper-right entry is negative.
It is not an independently chosen coefficient or eigenvalue witness. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM.ExactCanonicalTwist
open OrientedEllipticBasis NormalForm

def upperMultiplier (t : ℝ) : ℂ := ⟨t/2,Real.sqrt (1-(t/2)^2)⟩

theorem oriented_multiplier_eq (M : Mat2) (hdet : M.det=1)
    (hB : M 0 1<0) (z : ℂ)
    (he : Module.End.HasEigenvalue ((M.map Complex.ofReal).toLin') z)
    (hnorm : ‖z‖=1) (hσ : 0<sigma M z) : z=upperMultiplier M.trace := by
  have ht := congrArg Complex.re (EllipticSpectralGaps.trace_of_quadratic M.trace z hnorm
    (EllipticSpectralGaps.eigenvalue_quadratic M hdet z he))
  simp only [Complex.add_re,Complex.star_def,Complex.conj_re,Complex.ofReal_re] at ht
  have hre : z.re=M.trace/2 := by linarith
  have hi : 0<z.im := (mul_pos_iff_of_pos_left (neg_pos.mpr hB)).mp hσ
  have hn : z.re^2+z.im^2=1 := by
    have h := Complex.normSq_eq_norm_sq z
    rw [hnorm,Complex.normSq_apply] at h
    nlinarith only [h]
  have hs : 1-(M.trace/2)^2=z.im^2 := by rw [← hre]; linarith
  apply Complex.ext
  · exact hre
  · change z.im=Real.sqrt (1-(M.trace/2)^2)
    rw [hs,Real.sqrt_sq_eq_abs,abs_of_pos hi]

variable {c : Core} {m : Plane} {T : ℝ}

def scalarTrace (J : Packet) : ℝ := J.A 0 0+J.A 1 1

theorem scalarTrace_actual (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hA : AnalyticAt ℝ N.returnMap m) :
    scalarTrace (canonical (FluxDensityBounds.values c m) (actualPacket N))=
      N.areaDerivativeMatrix.trace := by
  rw [canonical_actual,Matrix.trace_fin_two]
  change N.canonicalLinear 0 0+N.canonicalLinear 1 1=_
  rw [matrix_actual N hm hA 0 0,matrix_actual N hm hA 1 1]

/-- Ratio computed using the evaluator's positive square-root branch is the
original normalized twist for the very same oriented multiplier. -/
theorem upper_branch_ratio (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hA : AnalyticAt ℝ N.returnMap m)
    (hdet : N.areaDerivativeMatrix.det=1) (hB : N.areaDerivativeMatrix 0 1<0) (z : ℂ)
    (he : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (hσ : 0<sigma N.areaDerivativeMatrix z) (hnorm : ‖z‖=1)
    (hd : ∀ j : Fin 8, NormalForm.denominator z j ≠ 0) :
    (evaluate (FluxDensityBounds.values c m) (actualPacket N)
      (upperMultiplier (scalarTrace (canonical (FluxDensityBounds.values c m) (actualPacket N))))).ratio=
      twistExpression z (N.normalizedCoefficients z) := by
  rw [scalarTrace_actual N hm hA,
    ← oriented_multiplier_eq N.areaDerivativeMatrix hdet hB z he hnorm hσ]
  exact evaluate_ratio N hm hA hdet z he hσ hnorm hd

end ABCFlow.KAM.ExactCanonicalTwist
