/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankAShortPolynomial
import ABCFlow.BankALongCoordinates

/-! Exact inverse physical clock for the short orbit, including the reflected
alpha argument. The positive coordinate is restricted explicitly to (0,1). -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.BankAShortCoordinates
open BankA BankAShortPolynomial

def clock (x : ℝ) : ℝ := -Real.log (x⁻¹-1)/rate
abbrev reflectionTime := BankALongCoordinates.reflectionTime

theorem inverse_sub_pos {x : ℝ} (hx : 0 < x) (hx1 : x < 1) : 0 < x⁻¹-1 := by
  have hi : 1 < x⁻¹ := (one_lt_inv₀ hx).mpr hx1
  linarith

theorem exp_clock {x : ℝ} (hx : 0 < x) (hx1 : x < 1) :
    Real.exp (-rate*clock x) = x⁻¹-1 := by
  have he : -rate*clock x = Real.log (x⁻¹-1) := by
    unfold clock
    field_simp [rate_pos.ne']
  rw [he,Real.exp_log (inverse_sub_pos hx hx1)]

theorem clock_parameter {x : ℝ} (hx : 0 < x) (hx1 : x < 1) :
    parameter (-1) (clock x) = spatial x := by
  rw [parameter,exp_clock hx hx1]
  rw [show (-1:ℝ)*(x⁻¹-1)-1 = -x⁻¹ by ring,
    Real.arctan_neg,Real.arctan_inv_of_pos hx]
  unfold spatial
  ring

theorem clock_hasDerivAt {x : ℝ} (hx : 0 < x) (hx1 : x < 1) :
    HasDerivAt clock (1/(rate*x*(1-x))) x := by
  have hlog := ((((hasDerivAt_id x).inv hx.ne').sub_const 1).log
    (inverse_sub_pos hx hx1).ne').neg.div_const rate
  convert! hlog using 1
  simp only [id_eq,Pi.inv_apply]
  field_simp [hx.ne',rate_pos.ne',show 1-x ≠ 0 by linarith]
  <;> ring

theorem argument_in_x {ψ : ℝ → ℝ}
    (hψ : ∀ t, HasDerivAt ψ (projectiveField (parameter (-1) t) (ψ t)) t)
    {x : ℝ} (hx : 0 < x) (hx1 : x < 1) :
    HasDerivAt (fun x => ψ (clock x))
      (angleField x (ψ (clock x))) x := by
  simpa only [angleField,Function.comp_def,clock_parameter hx hx1,
    one_div,div_eq_mul_inv,one_mul] using!
    (hψ (clock x)).comp x (clock_hasDerivAt hx hx1)

theorem reflected_speed (s : ℝ) : speed (Real.pi/2-s) = speed s := by
  have he : Real.pi/2-s+Real.pi/4 = Real.pi-(s+Real.pi/4) := by ring
  rw [speed,speed,he,Real.sin_pi_sub]

theorem reflected_projective (s p : ℝ) :
    projectiveField (Real.pi/2-s) (-p) = projectiveField s p := by
  have he : Real.pi/2-s+Real.pi/4 = Real.pi-(s+Real.pi/4) := by ring
  simp only [projectiveField,he,Real.sin_pi_sub,Real.cos_pi_sub,
    Real.cos_neg,Real.sin_neg]
  ring

theorem initial_reflection : parameter (-1) reflectionTime = Real.pi/2-parameter (-1) 0 := by
  have he : -rate*reflectionTime = Real.log 2 := by
    unfold reflectionTime BankALongCoordinates.reflectionTime
    field_simp [rate_pos.ne']
  have ha := Real.arctan_add_eq_add_pi (x := (2:ℝ)) (y := (3:ℝ))
    (by norm_num) (by norm_num)
  norm_num [Real.arctan_neg,Real.arctan_one] at ha
  simp only [parameter,he,Real.exp_log (by norm_num : (0:ℝ)<2),mul_zero,
    Real.exp_zero]
  norm_num only [neg_mul,one_mul,show -(2:ℝ)-1 = -3 by norm_num,
    show -(1:ℝ)-1 = -2 by norm_num,Real.arctan_neg]
  linarith

theorem parameter_reflection (t : ℝ) :
    parameter (-1) (reflectionTime-t) = Real.pi/2-parameter (-1) t := by
  let s : ℝ → ℝ := fun t => Real.pi/2-parameter (-1) (reflectionTime-t)
  have hs (t : ℝ) : HasDerivAt s (speed (s t)) t := by
    have hp := ((parameter_hasDerivAt (-1) (reflectionTime-t)).comp t
      ((hasDerivAt_id t).const_sub reflectionTime)).const_sub (Real.pi/2)
    simpa only [s,Function.comp_def,mul_neg_one,neg_neg,reflected_speed] using hp
  have hf (t : ℝ) : HasDerivAt (fun t => arc (s t)) (field (arc (s t))) t := by
    rw [field_arc]
    apply hasDerivAt_pi.mpr
    intro i
    fin_cases i
    · simpa [arc,direction] using (hs t).const_add (3*Real.pi/4)
    · simpa [arc,direction] using hasDerivAt_const t (3*Real.pi/4)
    · simpa [arc,direction] using (hs t).const_sub (3*Real.pi/4)
  have hzero : arc (s 0) = trajectory (-1) 0 := by
    simp only [s,sub_zero,initial_reflection,sub_sub_cancel,trajectory]
  have h := congrFun (coverFlow_unique (trajectory (-1) 0) hf hzero) t
  rw [← trajectory_eq_coverFlow] at h
  have he := congrFun h 0
  change 3*Real.pi/4+s t = 3*Real.pi/4+parameter (-1) t at he
  dsimp [s] at he
  linarith

theorem reflected_argument {ψ : ℝ → ℝ}
    (hψ : ∀ t, HasDerivAt ψ (projectiveField (parameter (-1) t) (ψ t)) t) (t : ℝ) :
    HasDerivAt (fun t => -ψ (reflectionTime-t))
      (projectiveField (parameter (-1) t) (-ψ (reflectionTime-t))) t := by
  have h := ((hψ (reflectionTime-t)).comp t
    ((hasDerivAt_id t).const_sub reflectionTime)).neg
  have he : projectiveField (parameter (-1) t) (-ψ (reflectionTime-t)) =
      projectiveField (parameter (-1) (reflectionTime-t)) (ψ (reflectionTime-t)) := by
    rw [parameter_reflection]
    simpa only [neg_neg] using
      (reflected_projective (parameter (-1) t) (-ψ (reflectionTime-t))).symm
  simpa only [Function.comp_def,mul_neg_one,neg_neg,he] using! h

theorem reflected_argument_in_x {ψ : ℝ → ℝ}
    (hψ : ∀ t, HasDerivAt ψ (projectiveField (parameter (-1) t) (ψ t)) t)
    {x : ℝ} (hx : 0 < x) (hx1 : x < 1) :
    HasDerivAt (fun x => -ψ (reflectionTime-clock x))
      (angleField x (-ψ (reflectionTime-clock x))) x :=
  argument_in_x (reflected_argument hψ) hx hx1

end ABCFlow.BankAShortCoordinates
