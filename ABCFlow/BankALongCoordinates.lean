/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankALongGeometry
import ABCFlow.BankARationalProjective
import Mathlib.Analysis.Real.Pi.Bounds

/-! Exact time and rational spatial coordinates for the actual long orbit.
The rational coordinate is used only before physical time zero, where its
denominator is positive. Reflection supplies the alpha half. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.BankALongCoordinates
open BankA BankARationalProjective BankATransportedCones

def rationalCoordinate (t : ℝ) : ℝ := (Real.exp (-rate*t)-1)⁻¹
def clock (x : ℝ) : ℝ := -Real.log (1+x⁻¹)/rate
def reflectionTime : ℝ := -Real.log 2/rate

theorem atan_le_self {x : ℝ} (hx : 0 ≤ x) : Real.arctan x ≤ x := by
  simpa only [Real.tan_arctan] using
    Real.le_tan (Real.arctan_nonneg.mpr hx) (Real.arctan_lt_pi_div_two x)

theorem betaCone_rational {p : ℝ} (hp : p ∈ betaCone) :
    Real.arctan (1/4 : ℝ) ≤ p ∧ p ≤ Real.arctan (4 : ℝ) := by
  have ha := atan_le_self (by norm_num : (0 : ℝ) ≤ 1/4)
  have hi : Real.arctan (4 : ℝ) = Real.pi/2-Real.arctan (1/4 : ℝ) := by
    simpa using Real.arctan_inv_of_pos (by norm_num : (0 : ℝ) < 1/4)
  rw [hi]
  constructor <;> linarith [hp.1,hp.2,Real.pi_gt_three]

theorem rationalCoordinate_pos {t : ℝ} (ht : t < 0) : 0 < rationalCoordinate t := by
  apply inv_pos.mpr
  have he : 1 < Real.exp (-rate*t) := Real.one_lt_exp_iff.mpr (by nlinarith [rate_pos])
  linarith

theorem rationalCoordinate_hasDerivAt {t : ℝ} (ht : t < 0) :
    HasDerivAt rationalCoordinate (rate*rationalCoordinate t*(1+rationalCoordinate t)) t := by
  have hne : Real.exp (-rate*t)-1 ≠ 0 :=
    (inv_pos.mp (rationalCoordinate_pos ht)).ne'
  have he := (((Real.hasDerivAt_exp (-rate*t)).comp t
    ((hasDerivAt_id t).const_mul (-rate))).sub_const 1).inv hne
  have halg (z : ℝ) (hz : z ≠ 0) :
      rate*z⁻¹*(1+z⁻¹) = rate*(z+1)/z^2 := by
    field_simp
    <;> ring
  convert! he using 1
  simp only [rationalCoordinate, Function.comp_apply, mul_one]
  rw [halg _ hne]
  ring

theorem parameter_eq_spatial {t : ℝ} (ht : t < 0) :
    parameter 1 t = spatial (rationalCoordinate t) := by
  have hz : 0 < Real.exp (-rate*t)-1 := inv_pos.mp (rationalCoordinate_pos ht)
  rw [spatial,rationalCoordinate,Real.arctan_inv_of_pos hz]
  simp only [parameter,one_mul]
  ring

theorem clock_neg {x : ℝ} (hx : 0 < x) : clock x < 0 := by
  exact div_neg_of_neg_of_pos (neg_neg_of_pos (Real.log_pos
    (lt_add_of_pos_right 1 (inv_pos.mpr hx)))) rate_pos

theorem exp_clock {x : ℝ} (hx : 0 < x) : Real.exp (-rate*clock x) = 1+x⁻¹ := by
  have he : -rate*clock x = Real.log (1+x⁻¹) := by
    unfold clock
    field_simp [rate_pos.ne']
  rw [he,Real.exp_log (by positivity)]

theorem rationalCoordinate_clock {x : ℝ} (hx : 0 < x) : rationalCoordinate (clock x) = x := by
  rw [rationalCoordinate,exp_clock hx,add_sub_cancel_left,inv_inv]

theorem clock_parameter {x : ℝ} (hx : 0 < x) : parameter 1 (clock x) = spatial x := by
  rw [parameter_eq_spatial (clock_neg hx),rationalCoordinate_clock hx]

theorem clock_hasDerivAt {x : ℝ} (hx : 0 < x) :
    HasDerivAt clock (1/(rate*x*(1+x))) x := by
  have hlog := ((((hasDerivAt_id x).inv hx.ne').const_add 1).log
    (show 1+x⁻¹ ≠ 0 by positivity)).neg.div_const rate
  convert! hlog using 1
  simp only [id_eq,Pi.inv_apply]
  field_simp [hx.ne',rate_pos.ne',show 1+x ≠ 0 by positivity]
  <;> ring

theorem argument_in_x {ψ : ℝ → ℝ}
    (hψ : ∀ t, HasDerivAt ψ (projectiveField (parameter 1 t) (ψ t)) t)
    {x : ℝ} (hx : 0 < x) :
    HasDerivAt (fun x => ψ (clock x))
      (projectiveField (spatial x) (ψ (clock x))/(rate*x*(1+x))) x := by
  simpa only [Function.comp_def,clock_parameter hx,one_div,div_eq_mul_inv,one_mul] using!
    (hψ (clock x)).comp x (clock_hasDerivAt hx)

theorem clock_strictMono : StrictMonoOn clock (Ioi 0) := by
  intro x hx y hy hxy
  have hi : y⁻¹ < x⁻¹ := inv_strictAnti₀ hx hxy
  have hypos : 0 < 1+y⁻¹ := add_pos (by norm_num : (0 : ℝ) < 1) (inv_pos.mpr hy)
  have hxpos : 0 < 1+x⁻¹ := add_pos (by norm_num : (0 : ℝ) < 1) (inv_pos.mpr hx)
  have hl : Real.log (1+y⁻¹) < Real.log (1+x⁻¹) :=
    Real.strictMonoOn_log hypos hxpos (by linarith)
  exact (div_lt_div_iff_of_pos_right rate_pos).mpr (neg_lt_neg hl)

theorem rationalCoordinate_mono : StrictMonoOn rationalCoordinate (Iio 0) := by
  intro a ha b hb hab
  have hA : 0 < Real.exp (-rate*a)-1 := inv_pos.mp (rationalCoordinate_pos ha)
  have hB : 0 < Real.exp (-rate*b)-1 := inv_pos.mp (rationalCoordinate_pos hb)
  have he : Real.exp (-rate*b)-1 < Real.exp (-rate*a)-1 := by
    have h := Real.exp_lt_exp.mpr (show -rate*b < -rate*a by nlinarith [rate_pos])
    linarith
  exact inv_strictAnti₀ hB he

theorem beta_seed_tail : 2*Real.pi-1/2 ≤ parameter 1 (clock (1/1000000)) := by
  rw [clock_parameter (by norm_num),spatial]
  have h := atan_le_self (by norm_num : (0 : ℝ) ≤ 1/1000000)
  linarith

theorem reflected_speed (s : ℝ) : speed (5*Real.pi/2-s) = speed s := by
  have he : 5*Real.pi/2-s+Real.pi/4 = (Real.pi-(s+Real.pi/4))+2*Real.pi := by ring
  rw [speed,speed,he,Real.sin_add_two_pi,Real.sin_pi_sub]

theorem reflected_projective (s p : ℝ) :
    projectiveField (5*Real.pi/2-s) (-p) = projectiveField s p := by
  have he : 5*Real.pi/2-s+Real.pi/4 = (Real.pi-(s+Real.pi/4))+2*Real.pi := by ring
  simp only [projectiveField,he,Real.sin_add_two_pi,Real.cos_add_two_pi,
    Real.sin_pi_sub,Real.cos_pi_sub,Real.cos_neg,Real.sin_neg]
  ring

theorem parameter_reflectionTime : parameter 1 reflectionTime = 3*Real.pi/2 := by
  have he : -rate*reflectionTime = Real.log 2 := by
    unfold reflectionTime
    field_simp [rate_pos.ne']
  simp only [parameter,one_mul,he,Real.exp_log (by norm_num : (0 : ℝ) < 2)]
  norm_num only [show (2 : ℝ)-1=1 by norm_num,Real.arctan_one]
  ring

theorem parameter_reflection (t : ℝ) :
    parameter 1 (reflectionTime-t) = 5*Real.pi/2-parameter 1 t := by
  let s : ℝ → ℝ := fun t => 5*Real.pi/2-parameter 1 (reflectionTime-t)
  have hs (t : ℝ) : HasDerivAt s (speed (s t)) t := by
    have hp := ((parameter_hasDerivAt 1 (reflectionTime-t)).comp t
      ((hasDerivAt_id t).const_sub reflectionTime)).const_sub (5*Real.pi/2)
    simpa only [s,Function.comp_def,mul_neg_one,neg_neg,reflected_speed] using hp
  have hf (t : ℝ) : HasDerivAt (fun t => arc (s t)) (field (arc (s t))) t := by
    rw [field_arc]
    apply hasDerivAt_pi.mpr
    intro i
    fin_cases i
    · simpa [arc,direction] using (hs t).const_add (3*Real.pi/4)
    · simpa [arc,direction] using hasDerivAt_const t (3*Real.pi/4)
    · simpa [arc,direction] using (hs t).const_sub (3*Real.pi/4)
  have hzero : arc (s 0) = trajectory 1 0 := by
    simp only [s,sub_zero,parameter_reflectionTime]
    change arc (5*Real.pi/2-3*Real.pi/2) = arc (parameter 1 0)
    congr 1
    simp only [parameter,mul_zero,neg_zero,Real.exp_zero,one_mul,sub_self,Real.arctan_zero,
      mul_zero,add_zero]
    ring
  have h := congrFun (coverFlow_unique (trajectory 1 0) hf hzero) t
  rw [← trajectory_eq_coverFlow] at h
  have he := congrFun h 0
  change 3*Real.pi/4+s t = 3*Real.pi/4+parameter 1 t at he
  dsimp [s] at he
  linarith

theorem reflected_argument {ψ : ℝ → ℝ}
    (hψ : ∀ t, HasDerivAt ψ (projectiveField (parameter 1 t) (ψ t)) t) (t : ℝ) :
    HasDerivAt (fun t => -ψ (reflectionTime-t))
      (projectiveField (parameter 1 t) (-ψ (reflectionTime-t))) t := by
  have h := ((hψ (reflectionTime-t)).comp t
    ((hasDerivAt_id t).const_sub reflectionTime)).neg
  have he : projectiveField (parameter 1 t) (-ψ (reflectionTime-t)) =
      projectiveField (parameter 1 (reflectionTime-t)) (ψ (reflectionTime-t)) := by
    rw [parameter_reflection]
    simpa only [neg_neg] using
      (reflected_projective (parameter 1 t) (-ψ (reflectionTime-t))).symm
  simpa only [Function.comp_def,mul_neg_one,neg_neg,he] using! h

theorem reflected_argument_in_x {ψ : ℝ → ℝ}
    (hψ : ∀ t, HasDerivAt ψ (projectiveField (parameter 1 t) (ψ t)) t)
    {x : ℝ} (hx : 0 < x) :
    HasDerivAt (fun x => -ψ (reflectionTime-clock x))
      (projectiveField (spatial x) (-ψ (reflectionTime-clock x))/(rate*x*(1+x))) x :=
  argument_in_x (reflected_argument hψ) hx

theorem alpha_seed_tail : parameter 1 (reflectionTime-clock (1/1000000)) ≤ Real.pi/2+1/2 := by
  rw [parameter_reflection,clock_parameter (by norm_num),spatial]
  have h := atan_le_self (by norm_num : (0 : ℝ) ≤ 1/1000000)
  linarith

theorem alphaCone_neg {p : ℝ} (hp : p ∈ alphaCone) : -p ∈ betaCone := by
  constructor <;> linarith [hp.1,hp.2]

theorem midpoint_clock_fixed :
    reflectionTime-clock (1+Real.sqrt 2) = clock (1+Real.sqrt 2) := by
  have hs : 0 < Real.sqrt (2 : ℝ) := by positivity
  have hi : 1+(1+Real.sqrt 2)⁻¹ = Real.sqrt 2 := by
    have he := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
    field_simp
    nlinarith
  have hl : Real.log 2 = 2*Real.log (Real.sqrt 2) := by
    have h := Real.log_mul hs.ne' hs.ne'
    rw [← pow_two,Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)] at h
    linarith
  unfold reflectionTime clock
  rw [hi,hl]
  ring

theorem midpoint_parameter : parameter 1 (clock (1+Real.sqrt 2)) = 5*Real.pi/4 := by
  have h := parameter_reflection (clock (1+Real.sqrt 2))
  rw [midpoint_clock_fixed] at h
  linarith

end ABCFlow.BankALongCoordinates
