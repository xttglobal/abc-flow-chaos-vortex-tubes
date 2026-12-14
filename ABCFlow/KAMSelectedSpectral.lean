/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMSelectedLinearReturn
import ABCFlow.EllipticSpectralGaps

/-! The selected rectangle contains every oriented unit multiplier of the
same area matrix. Only exact rational square comparisons are required. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM.SelectedLinear
open OrientedEllipticBasis

theorem negative_unit_rectangle {x y a b L U : ℝ}
    (ha : 0 ≤ a) (hL : 0 ≤ L) (hU : 0 ≤ U)
    (hx : a ≤ x ∧ x ≤ b) (hy : y < 0) (hn : x^2+y^2=1)
    (hl : L^2 ≤ 1-b^2) (hu : 1-a^2 ≤ U^2) : -U ≤ y ∧ y ≤ -L := by
  have hx0 : 0 ≤ x := ha.trans hx.1
  have hb0 : 0 ≤ b := hx0.trans hx.2
  have hy0 : 0 ≤ -y := neg_nonneg.mpr hy.le
  have hxlo := (sq_le_sq₀ ha hx0).mpr hx.1
  have hxhi := (sq_le_sq₀ hx0 hb0).mpr hx.2
  have hylo : L^2 ≤ (-y)^2 := by nlinarith only [hn,hl,hxhi]
  have hyhi : (-y)^2 ≤ U^2 := by nlinarith only [hn,hu,hxlo]
  have hyl := (sq_le_sq₀ hL hy0).mp hylo
  have hyu := (sq_le_sq₀ hy0 hU).mp hyhi
  constructor <;> linarith

theorem spectral_gates :
    0 ≤ SelectedNumerator.Z.re.lo ∧
    0 ≤ -SelectedNumerator.Z.im.hi ∧
    0 ≤ -SelectedNumerator.Z.im.lo ∧
    (-SelectedNumerator.Z.im.hi)^2 ≤ 1-SelectedNumerator.Z.re.hi^2 ∧
    1-SelectedNumerator.Z.re.lo^2 ≤ (-SelectedNumerator.Z.im.lo)^2 := by
  decide +kernel

theorem upper_right_pos {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood .ii m T) (hm : m ∈ recordedFixedBox .ii)
    (hT : T ∈ Set.Icc (1238586462630/100000000000 : ℝ)
      (1238586462637/100000000000))
    (hτ : DifferentiableAt ℝ N.time m) (ha : AnalyticAt ℝ N.returnMap m) :
    0 < N.areaDerivativeMatrix 0 1 := by
  have hA := selected_A_mem N hm hT hτ ha.differentiableAt
  have hp : (0 : ℝ) < (SelectedNumerator.P.A 1 0).lo := by
    exact_mod_cast (show 0 < (SelectedNumerator.P.A 1 0).lo by decide +kernel)
  have hr : 0 < (N.rawColumn 1) 0 := hp.trans_le (hA 1 0).1
  have hlin := congrFun
    (N.area_linear_canonical (recordedFixedBox_subset_fluxBox .ii hm) ha 1) 0
  change N.areaDerivativeMatrix 0 1 = density .ii m * (N.rawColumn 1) 0 at hlin
  rw [hlin]
  exact mul_pos (density_pos_on_fluxBox .ii (recordedFixedBox_subset_fluxBox .ii hm)) hr

theorem selected_Z_mem {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood .ii m T)
    (hdet : N.areaDerivativeMatrix.det = 1)
    (ht : N.areaDerivativeMatrix.trace ∈ KAMCoreIIPrecise.traceBox)
    (hB : 0 < N.areaDerivativeMatrix 0 1) {z : ℂ}
    (he : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (hnorm : ‖z‖ = 1) (hσ : 0 < sigma N.areaDerivativeMatrix z) :
    z ∈ SelectedNumerator.Z := by
  have hc := EllipticSpectralGaps.trace_of_quadratic N.areaDerivativeMatrix.trace z hnorm
    (EllipticSpectralGaps.eigenvalue_quadratic N.areaDerivativeMatrix hdet z he)
  have ht' := congrArg Complex.re hc
  simp only [Complex.add_re, Complex.star_def, Complex.conj_re, Complex.ofReal_re] at ht'
  have hre : (SelectedNumerator.Z.re.lo : ℝ) ≤ z.re ∧ z.re ≤ (SelectedNumerator.Z.re.hi : ℝ) := by
    rcases ht with ⟨hl,hu⟩
    norm_num only [KAMCoreIIPrecise.traceBox,SelectedNumerator.Z,
      Rat.cast_div,Rat.cast_ofNat] at hl hu ⊢
    constructor <;> linarith
  have hy : z.im < 0 := by
    by_contra h
    have hy0 : 0 ≤ z.im := le_of_not_gt h
    have hp := mul_nonneg hB.le hy0
    change 0 < -(N.areaDerivativeMatrix 0 1) * z.im at hσ
    nlinarith
  have hn : z.re^2+z.im^2=1 := by
    have h := Complex.normSq_eq_norm_sq z
    rw [hnorm,Complex.normSq_apply] at h
    nlinarith only [h]
  obtain ⟨ga,gL,gU,glo,ghi⟩ := spectral_gates
  have hrect := negative_unit_rectangle (x:=z.re) (y:=z.im)
    (a:=(SelectedNumerator.Z.re.lo : ℝ)) (b:=(SelectedNumerator.Z.re.hi : ℝ))
    (L:=(-SelectedNumerator.Z.im.hi : ℚ)) (U:=(-SelectedNumerator.Z.im.lo : ℚ))
    (by exact_mod_cast ga) (by exact_mod_cast gL) (by exact_mod_cast gU)
    hre hy hn (by exact_mod_cast glo) (by exact_mod_cast ghi)
  refine ⟨hre,?_⟩
  change (SelectedNumerator.Z.im.lo : ℝ) ≤ z.im ∧ z.im ≤ (SelectedNumerator.Z.im.hi : ℝ)
  simpa only [Rat.cast_neg,neg_neg] using hrect

end ABCFlow.KAM.SelectedLinear
