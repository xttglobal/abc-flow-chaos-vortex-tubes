/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserMapDomains

/-! One compatible allocation for both analytic and accumulated-chart domains.
These are local margins, not an infinite schedule or an inner dynamics self-map. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser

structure LocalMargins (r q R β γ Bu Bv Kf Kg κ : ℝ) : Prop where
  solve_pos : 0<r-q
  solve_order : r-2*q<r-q
  solve_input : r-q<r
  target_pos : 0<r-4*q
  inverse_angle : R/4≤(r-2*q)-(r-4*q)
  inverse_radial : R/4≤R/2-R/4
  displacement : max Bu Bv≤(1-κ)*(R/4)
  forward_angle : (r-8*q+Bu)+|γ| * (β+Bv)+Kf≤r-4*q
  forward_radial : (β+Bv)+Kg≤R/4
  inner_angle : r-8*q≤r-4*q
  inner_radial : β≤R/4
  shear_angle : r-8*q+|γ| * β≤r-2*q
  input_reserve : R/4≤2*q
  control_angle : r-2*q+Bu≤r
  control_radial : R/2+Bv≤R

theorem local_margins {r q R β γ Bu Bv Kf Kg κ : ℝ}
    (hq : 0<q) (hr : 0<r-8*q) (hR : 0<R)
    (hwidth : (1+|γ|)*R≤8*q) (hβ : β≤R/8)
    (hu : Bu≤R/16) (hv : Bv≤R/16) (hf : Kf≤R/16) (hg : Kg≤R/16)
    (hκ : κ≤1/2) : LocalMargins r q R β γ Bu Bv Kf Kg κ := by
  have hG : 0≤|γ| := abs_nonneg γ
  have hGR : 0≤|γ| * R := mul_nonneg hG hR.le
  have hRq : R≤8*q := by nlinarith only [hwidth,hGR]
  have hrad : β+Bv≤3*R/16 := by linarith
  have hangle := mul_le_mul_of_nonneg_left hrad hG
  have hshear := mul_le_mul_of_nonneg_left hβ hG
  have hmax : max Bu Bv≤R/16 := max_le hu hv
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · linarith
  · linarith
  · linarith
  · linarith
  · linarith
  · linarith
  · nlinarith only [hmax,hκ,hR]
  · nlinarith only [hu,hf,hangle,hwidth,hR,hq]
  · linarith
  · linarith
  · linarith
  · nlinarith only [hshear,hwidth,hR,hq]
  · linarith
  · linarith
  · linarith

theorem derivative_small_of_value_small {J d R κ : ℝ}
    (hR : 0<R) (hsmall : J*d≤R/16) (hκ : κ≤5*J*d/R) : κ≤5/16 ∧ κ<1/2 := by
  have hh : 5*J*d/R≤5/16 := (div_le_iff₀ hR).2 (by linarith)
  exact ⟨hκ.trans hh, lt_of_le_of_lt (hκ.trans hh) (by norm_num)⟩

theorem centered_parameter_disk {c : ℂ} {R : ℝ} (hR : 0<R) :
    Metric.closedBall c (R/2+R/4)⊆Metric.ball c R := by
  intro z hz
  change dist z c≤R/2+R/4 at hz
  change dist z c<R
  exact lt_of_le_of_lt hz (by linarith)

theorem whole_control_mapsTo {H : (ℂ × ℂ) → ℂ × ℂ}
    {r q R Bu Bv : ℝ} {c : ℂ}
    (hu : ∀ p∈polydomain (r-2*q) (R/2) c, ‖(H p).1‖≤Bu)
    (hv : ∀ p∈polydomain (r-2*q) (R/2) c, ‖(H p).2‖≤Bv)
    (ha : r-2*q+Bu≤r) (hb : R/2+Bv≤R) :
    Set.MapsTo (fun p => p+H p) (polydomain (r-2*q) (R/2) c) (polydomain r R c) :=
  fun _ hp => polydomain_mono ha hb (displacement_mapsTo hu hv hp)

end ABCFlow.Moser

