/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankACompleteTrajectories

/-! A rational-polynomial certificate interface for the long normal transport.
For s=2π−2 atan x and an angle barrier atan R(x), all differential residuals
reduce exactly to polynomial arithmetic. No numerical transport is assumed. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.BankARationalProjective
open BankA

def spatial (x : ℝ) : ℝ := 2*Real.pi - 2*Real.arctan x
def numerator (x y : ℝ) : ℝ :=
  2*(1+x^2) - (1+2*x-x^2)*y - (1-2*x-x^2)*y^2
def residual (x y dy : ℝ) : ℝ := x*(1+x)*(1+x^2)*dy - numerator x y
def barrierVelocity (x y dy : ℝ) : ℝ :=
  (1/(1+y^2)) * (dy * (rate*x*(1+x)))

theorem arctan_mixed (x : ℝ) :
    Real.sin (Real.arctan x) * Real.cos (Real.arctan x) = x/(1+x^2) := by
  rw [Real.sin_arctan,Real.cos_arctan,div_mul_div_comm,mul_one,← pow_two,
    Real.sq_sqrt (by positivity : (0 : ℝ) ≤ 1+x^2)]

theorem spatial_trig (x : ℝ) :
    Real.sin (spatial x+Real.pi/4) = rate*(1-2*x-x^2)/(1+x^2) ∧
    Real.cos (spatial x+Real.pi/4) = rate*(1+2*x-x^2)/(1+x^2) := by
  have hsin : Real.sin (2*Real.arctan x) = 2*x/(1+x^2) := by
    rw [Real.sin_two_mul,mul_assoc,arctan_mixed]
    ring
  have hcos : Real.cos (2*Real.arctan x) = 2/(1+x^2)-1 := by
    rw [Real.cos_two_mul,Real.cos_sq_arctan]
    ring
  have he : spatial x+Real.pi/4 = (Real.pi/4-2*Real.arctan x)+2*Real.pi := by
    unfold spatial
    ring
  rw [he,Real.sin_add_two_pi,Real.cos_add_two_pi,Real.sin_sub,Real.cos_sub,
    Real.sin_pi_div_four,Real.cos_pi_div_four,hsin,hcos]
  constructor <;> unfold rate <;>
    field_simp [show 1+x^2 ≠ 0 by positivity] <;> ring

theorem spatial_speed (x : ℝ) :
    speed (spatial x) = -2*rate*x*(1+x)/(1+x^2) := by
  rw [speed,(spatial_trig x).1]
  unfold rate
  field_simp [show 1+x^2 ≠ 0 by positivity] <;> ring

theorem projective_atan (x y : ℝ) :
    projectiveField (spatial x) (Real.arctan y) =
      rate*numerator x y/((1+x^2)*(1+y^2)) := by
  rw [projectiveField,Real.cos_sq_arctan,Real.sin_sq_arctan,
    (spatial_trig x).1,(spatial_trig x).2]
  rw [mul_assoc (rate*(1+2*x-x^2)/(1+x^2)),
    mul_comm (Real.cos (Real.arctan y)),arctan_mixed]
  unfold rate numerator
  field_simp [show 1+x^2 ≠ 0 by positivity,show 1+y^2 ≠ 0 by positivity] <;> ring

theorem derivative_gap (x y dy : ℝ) :
    barrierVelocity x y dy - projectiveField (spatial x) (Real.arctan y) =
      rate*residual x y dy/((1+x^2)*(1+y^2)) := by
  rw [projective_atan]
  unfold barrierVelocity residual
  field_simp [show 1+x^2 ≠ 0 by positivity,show 1+y^2 ≠ 0 by positivity] <;> ring

/-- The upper polynomial barrier controls the original real angle directly;
no division by the actual normal's first coordinate is required. -/
theorem upper_barrier {x ψ R dR : ℝ → ℝ} {a b : ℝ}
    (hx : ∀ t ∈ Icc a b, HasDerivAt x (rate*x t*(1+x t)) t)
    (hψ : ∀ t ∈ Icc a b, HasDerivAt ψ (projectiveField (spatial (x t)) (ψ t)) t)
    (hR : ∀ z, HasDerivAt R (dR z) z)
    (hres : ∀ t ∈ Ico a b, 0 < residual (x t) (R (x t)) (dR (x t)))
    (hinit : ψ a ≤ Real.arctan (R (x a))) :
    ∀ t ∈ Icc a b, ψ t ≤ Real.arctan (R (x t)) := by
  have hB (t : ℝ) (ht : t ∈ Icc a b) :
      HasDerivAt (fun s => Real.arctan (R (x s)))
        (barrierVelocity (x t) (R (x t)) (dR (x t))) t :=
    ((hR (x t)).comp t (hx t ht)).arctan
  apply image_le_of_deriv_right_lt_deriv_boundary'
    (fun t ht => (hψ t ht).continuousAt.continuousWithinAt)
    (fun t ht => (hψ t ⟨ht.1,ht.2.le⟩).hasDerivWithinAt) hinit
    (fun t ht => (hB t ht).continuousAt.continuousWithinAt)
    (fun t ht => (hB t ⟨ht.1,ht.2.le⟩).hasDerivWithinAt)
  intro t ht he
  rw [he]
  have hp : 0 < rate*residual (x t) (R (x t)) (dR (x t))/
      ((1+(x t)^2)*(1+(R (x t))^2)) :=
    div_pos (mul_pos rate_pos (hres t ht)) (by positivity)
  rw [← derivative_gap] at hp
  linarith

theorem lower_barrier {x ψ R dR : ℝ → ℝ} {a b : ℝ}
    (hx : ∀ t ∈ Icc a b, HasDerivAt x (rate*x t*(1+x t)) t)
    (hψ : ∀ t ∈ Icc a b, HasDerivAt ψ (projectiveField (spatial (x t)) (ψ t)) t)
    (hR : ∀ z, HasDerivAt R (dR z) z)
    (hres : ∀ t ∈ Ico a b, residual (x t) (R (x t)) (dR (x t)) < 0)
    (hinit : Real.arctan (R (x a)) ≤ ψ a) :
    ∀ t ∈ Icc a b, Real.arctan (R (x t)) ≤ ψ t := by
  have hB (t : ℝ) (ht : t ∈ Icc a b) :
      HasDerivAt (fun s => Real.arctan (R (x s)))
        (barrierVelocity (x t) (R (x t)) (dR (x t))) t :=
    ((hR (x t)).comp t (hx t ht)).arctan
  have hneg : ∀ t ∈ Icc a b, -ψ t ≤ -Real.arctan (R (x t)) := by
    apply image_le_of_deriv_right_lt_deriv_boundary'
      (f := fun t => -ψ t) (B := fun t => -Real.arctan (R (x t)))
      (fun t ht => (hψ t ht).neg.continuousAt.continuousWithinAt)
      (fun t ht => (hψ t ⟨ht.1,ht.2.le⟩).neg.hasDerivWithinAt) (neg_le_neg hinit)
      (fun t ht => (hB t ht).neg.continuousAt.continuousWithinAt)
      (fun t ht => (hB t ⟨ht.1,ht.2.le⟩).neg.hasDerivWithinAt)
    intro t ht he
    have he' : ψ t = Real.arctan (R (x t)) := neg_injective he
    rw [he']
    have hn : rate*residual (x t) (R (x t)) (dR (x t))/
        ((1+(x t)^2)*(1+(R (x t))^2)) < 0 :=
      div_neg_of_neg_of_pos (mul_neg_of_pos_of_neg rate_pos (hres t ht)) (by positivity)
    rw [← derivative_gap] at hn
    linarith
  intro t ht
  exact neg_le_neg_iff.mp (hneg t ht)

end ABCFlow.BankARationalProjective
