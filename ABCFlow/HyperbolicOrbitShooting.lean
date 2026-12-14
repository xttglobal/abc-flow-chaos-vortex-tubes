/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicOrbitSymmetry
import ABCFlow.FunctionalCenteredShooting
import ABCFlow.AnalyticEvent

/-! Exact affine section and scalar shooting consumer for the historical orbit.
All event and finite sign premises are explicit. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.HyperbolicOrbit
open Set

def normalRow : RationalVector :=
  ![(-4960699755417743 : ℚ)/288230376151711744,
    (1677401038079153 : ℚ)/18014398509481984,
    (1677401038079153 : ℚ)/18014398509481984]
def event : Space →L[ℝ] ℝ := rationalRow normalRow
def target : Space := ![-3/4,1/2,2]
def level : ℝ := event (Real.pi • target)
def residual (τ : ℝ → ℝ) (a : ℝ) : ℝ :=
  coverFlow (τ a) (physicalStart a) 0 + 3*Real.pi/4

@[fun_prop] theorem physicalStart_continuous : Continuous physicalStart := by
  unfold physicalStart start
  fun_prop

theorem half_hit_of_zero (a t : ℝ)
    (he : event (coverFlow t (physicalStart a)) = level)
    (hx : coverFlow t (physicalStart a) 0 + 3*Real.pi/4 = 0) :
    scaledFlow t (start a) 0 = -3/4 ∧
      scaledFlow t (start a) 1 + scaledFlow t (start a) 2 = 5/2 := by
  have hc := pi_smul_scaledFlow t (start a)
  have hc0 := congrFun hc 0
  have hc1 := congrFun hc 1
  have hc2 := congrFun hc 2
  change Real.pi * scaledFlow t (start a) 0 = coverFlow t (physicalStart a) 0 at hc0
  change Real.pi * scaledFlow t (start a) 1 = coverFlow t (physicalStart a) 1 at hc1
  change Real.pi * scaledFlow t (start a) 2 = coverFlow t (physicalStart a) 2 at hc2
  have hn : (normalRow 1 : ℝ) ≠ 0 := by norm_num [normalRow]
  have he' : (normalRow 0 : ℝ)*(coverFlow t (physicalStart a) 0+3*Real.pi/4) +
      (normalRow 1 : ℝ)*(coverFlow t (physicalStart a) 1+
        coverFlow t (physicalStart a) 2-5*Real.pi/2)=0 := by
    simp only [event,level,rationalRow_apply,target,Fin.sum_univ_three,
      Pi.smul_apply,smul_eq_mul,Matrix.cons_val_zero,Matrix.cons_val_one,
      Matrix.cons_val_two,Matrix.vecHead,Matrix.vecTail] at he
    have hn2 : normalRow 2=normalRow 1 := rfl
    rw [hn2] at he
    change (normalRow 0 : ℝ)*coverFlow t (physicalStart a) 0+
      (normalRow 1 : ℝ)*coverFlow t (physicalStart a) 1+
      (normalRow 1 : ℝ)*coverFlow t (physicalStart a) 2 =
      (normalRow 0 : ℝ)*(Real.pi*(-3/4))+
      (normalRow 1 : ℝ)*(Real.pi*(1/2))+(normalRow 1 : ℝ)*(Real.pi*2) at he
    linear_combination he
  rw [hx,mul_zero,zero_add] at he'
  have hyz := (mul_eq_zero.mp he').resolve_left hn
  constructor
  · apply mul_left_cancel₀ Real.pi_ne_zero
    linarith only [hc0,hx]
  · apply mul_left_cancel₀ Real.pi_ne_zero
    linarith only [hc1,hc2,hyz]

theorem residual_continuousOn (τ : ℝ → ℝ) {l u : ℝ}
    (hτ : ContinuousOn τ (Icc l u)) : ContinuousOn (residual τ) (Icc l u) := by
  have hc : ContinuousOn (fun a => coverFlow (τ a) (physicalStart a)) (Icc l u) :=
    coverFlow.cont'.comp_continuousOn (hτ.prodMk physicalStart_continuous.continuousOn)
  exact ((continuous_apply 0).comp_continuousOn hc).add continuous_const.continuousOn

theorem orbit_of_face_signs (τ : ℝ → ℝ) {l u tL tU : ℝ}
    (hlu : l ≤ u) (htL : 0<tL) (hτ : ContinuousOn τ (Icc l u))
    (ht : ∀ a ∈ Icc l u, τ a ∈ Icc tL tU)
    (he : ∀ a ∈ Icc l u, event (coverFlow (τ a) (physicalStart a)) = level)
    (hl : residual τ l ≤ 0) (hu : 0 ≤ residual τ u) :
    ∃ a ∈ Icc l u, ∃ t ∈ Icc tL tU,
      coverFlow (2*t) (physicalStart a)=physicalStart a+deck winding ∧
      IsLeast {s : ℝ | 0<s ∧ torusFlow s (project (physicalStart a))=
        project (physicalStart a)} (2*t) := by
  obtain ⟨a,ha,hzero⟩ := intermediate_value_Icc hlu (residual_continuousOn τ hτ)
    (show (0 : ℝ) ∈ Icc (residual τ l) (residual τ u) from ⟨hl,hu⟩)
  obtain ⟨hx,hyz⟩ := half_hit_of_zero a (τ a) (he a ha) hzero
  exact ⟨a,ha,τ a,ht a ha,physical_closes a (τ a) hx hyz,
    least_period_of_half_hit a (τ a) (htL.trans_le (ht a ha).1) hx hyz⟩

end ABCFlow.HyperbolicOrbit
