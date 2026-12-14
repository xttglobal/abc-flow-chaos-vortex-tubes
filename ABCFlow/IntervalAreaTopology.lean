/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RadialAreaFunctional
import Mathlib.Topology.Order.ProjIcc
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.ContinuousMap.Algebra

/-! The existing scalar radial-area functional on continuous profiles over
a compact interval. The extension is clamped only for integral bookkeeping;
it is not a periodic extension of dynamics. -/
set_option autoImplicit false
noncomputable section
open MeasureTheory

namespace ABCFlow.RotationAverage

abbrev IntervalProfile (T : ℝ) := C(Set.Icc (0 : ℝ) T, ℝ)

def periodIntegral {T : ℝ} (hT : 0 ≤ T) (f : IntervalProfile T) : ℝ :=
  ∫ θ in 0..T, Set.IccExtend hT f θ

def intervalArea {T : ℝ} (hT : 0 ≤ T) (f : IntervalProfile T) : ℝ :=
  radialArea T (Set.IccExtend hT f)

theorem period_integral_lipschitz {T : ℝ} (hT : 0 ≤ T) :
    LipschitzWith ⟨T,hT⟩ (periodIntegral hT) := by
  rw [lipschitzWith_iff_dist_le_mul]
  intro f g
  have hf : Continuous (Set.IccExtend hT f) := f.continuous.Icc_extend'
  have hg : Continuous (Set.IccExtend hT g) := g.continuous.Icc_extend'
  have hp (θ : ℝ) : ‖Set.IccExtend hT f θ-Set.IccExtend hT g θ‖≤dist f g := by
    have hh := ContinuousMap.dist_apply_le_dist (f := f) (g := g) (Set.projIcc 0 T hT θ)
    simpa only [Set.IccExtend,Function.comp_def,Real.dist_eq,Real.norm_eq_abs] using hh
  have hb := intervalIntegral.norm_integral_le_of_norm_le_const
    (a := 0) (b := T) (fun θ _ => hp θ)
  change dist (∫ θ in 0..T, Set.IccExtend hT f θ)
    (∫ θ in 0..T, Set.IccExtend hT g θ)≤T*dist f g
  rw [Real.dist_eq,← intervalIntegral.integral_sub
    (hf.intervalIntegrable _ _) (hg.intervalIntegrable _ _)]
  simpa only [Real.norm_eq_abs,sub_zero,abs_of_nonneg hT,mul_comm] using hb

theorem interval_area_eq_periodIntegral_sq {T : ℝ} (hT : 0 ≤ T) (f : IntervalProfile T) :
    intervalArea hT f=(1/2)*periodIntegral hT (f*f) := by
  simp only [intervalArea,radialArea,periodIntegral,Set.IccExtend,Function.comp_def,
    ContinuousMap.mul_apply,pow_two]

theorem interval_area_continuous {T : ℝ} (hT : 0 ≤ T) : Continuous (intervalArea hT) := by
  have he : intervalArea hT=(fun f : IntervalProfile T => (1/2)*periodIntegral hT (f*f)) :=
    funext (interval_area_eq_periodIntegral_sq hT)
  rw [he]
  exact continuous_const.mul ((period_integral_lipschitz hT).continuous.comp
    (continuous_id.mul continuous_id))

def restrictProfile (T : ℝ) (ρ : ℝ → ℝ) (hρ : Continuous ρ) : IntervalProfile T :=
  ⟨fun θ => ρ θ,hρ.comp continuous_subtype_val⟩

theorem interval_area_restrict {T : ℝ} (hT : 0 ≤ T) (ρ : ℝ → ℝ) (hρ : Continuous ρ) :
    intervalArea hT (restrictProfile T ρ hρ)=radialArea T ρ := by
  unfold intervalArea radialArea
  congr 1
  apply intervalIntegral.integral_congr
  intro θ hθ
  have ht : θ∈Set.Icc (0 : ℝ) T := by simpa only [Set.uIcc_of_le hT] using hθ
  change (Set.IccExtend hT (restrictProfile T ρ hρ) θ)^2=(ρ θ)^2
  rw [Set.IccExtend_of_mem hT (restrictProfile T ρ hρ) ht]
  rfl

end ABCFlow.RotationAverage

