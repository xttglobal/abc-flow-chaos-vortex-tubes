/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.DoubletonTangent
import ABCFlow.VariationalTimePad

/-! Cheap actual tubes around accepted center trajectories. A single global
short-time spatial Lipschitz bound replaces derivative-tube recertification. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.ShortFlowTube
open Set

theorem derivative_norm_le {t : ℝ} (ht : |t| ≤ 1/4) (x : Space) :
    ‖flowDerivative t x‖ ≤ 2 := by
  apply ContinuousLinearMap.opNorm_le_bound _ (by norm_num)
  intro u
  apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
  intro i
  have he := TimeTaylor.coverFlow_fderiv_apply_error 0 x u i (by linarith : |t|<1/2)
  simp only [Finset.sum_range_succ,Finset.sum_range_zero,zero_add,pow_zero,one_mul,
    TimeTaylor.coefficient_zero,(hasFDerivAt_apply i x).fderiv,
    ContinuousLinearMap.proj_apply,Nat.zero_add,pow_one] at he
  have hc : 2*|t|/(1-2*|t|) ≤ 1 := (div_le_one (by linarith)).mpr (by linarith)
  have hh := he.trans (mul_le_of_le_one_left (norm_nonneg u) hc)
  change ‖(fderiv ℝ (coverFlow t) x) u i‖ ≤ 2*‖u‖
  rw [Real.norm_eq_abs]
  have hu := norm_le_pi_norm u i
  rw [Real.norm_eq_abs] at hu
  have ha := abs_add_le ((fderiv ℝ (coverFlow t) x) u i-u i) (u i)
  rw [sub_add_cancel] at ha
  linarith

theorem spatial_dist_le {t : ℝ} (ht : |t| ≤ 1/4) (x y : Space) :
    ‖coverFlow t x-coverFlow t y‖ ≤ 2*‖x-y‖ := by
  exact Convex.norm_image_sub_le_of_norm_hasFDerivWithin_le
    (fun z (_ : z ∈ (univ : Set Space)) => (coverFlow_differentiable t z).hasFDerivAt.hasFDerivWithinAt)
    (fun z _ => derivative_norm_le ht z) convex_univ (mem_univ y) (mem_univ x)

theorem input_offset_mem {m : ℕ} (c : DoubletonEndpoint m)
    {ξ : Fin m → ℝ} {x : Space} (hx : c.input.MemAt ξ x) :
    ∀ i, (x-rationalVector c.input.center) i ∈ c.affine.inputOffset i := by
  obtain ⟨hξ,η,hη,rfl⟩ := hx
  have hp : ∀ j, Fin.addCases ξ η j ∈ c.affine.parameters j := by
    intro j
    refine Fin.addCases ?_ ?_ j
    · intro k
      simpa only [DoubletonEndpoint.affine,Fin.addCases_left] using hξ k
    · intro k
      simpa only [DoubletonEndpoint.affine,Fin.addCases_right] using hη k
  have h := c.affine.inputOffset_mem (Fin.addCases ξ η) hp
  have he : c.input.point ξ η-rationalVector c.input.center =
      affineCombination c.affine.inputFrame (Fin.addCases ξ η) := by
    simp only [Doubleton.point,DoubletonEndpoint.affine,affineCombination_join]
    abel
  rw [he]
  exact h

theorem tube_mem {m : ℕ} (c : DoubletonEndpoint m) (hc : c.Accepted) {ρ : ℚ}
    (hr : 0 ≤ ρ) (hρ : ∀ i, TrigInterval.magnitude (c.affine.inputOffset i) ≤ ρ)
    (hsmall : c.position.time ≤ 1/4) {ξ : Fin m → ℝ} {x : Space}
    (hx : c.input.MemAt ξ x) {t : ℝ} (ht : t ∈ Icc 0 (c.position.time : ℝ)) :
    ∀ i, coverFlow t x i ∈ (c.position.tubeBox i).pad (2*ρ) := by
  have hnorm : ‖x-rationalVector c.input.center‖ ≤ (ρ : ℝ) := by
    apply (pi_norm_le_iff_of_nonneg (Rat.cast_nonneg.mpr hr)).mpr
    intro i
    rw [Real.norm_eq_abs]
    exact (TrigInterval.abs_le_magnitude (input_offset_mem c hx i)).trans (Rat.cast_le.mpr (hρ i))
  have htime : |t| ≤ 1/4 := by
    rw [abs_of_nonneg ht.1]
    have hh : (c.position.time : ℝ) ≤ ((1/4 : ℚ) : ℝ) := Rat.cast_le.mpr hsmall
    norm_num only [Rat.cast_div,Rat.cast_one,Rat.cast_ofNat] at hh
    exact ht.2.trans hh
  have hdiff := (spatial_dist_le htime x (rationalVector c.input.center)).trans
    (mul_le_mul_of_nonneg_left hnorm (by norm_num : (0 : ℝ) ≤ 2))
  have hcenter := c.position.tube_sound hc.1 (rationalVector c.input.center)
    (fun i => RationalInterval.mem_of_included (hc.2.1.1 i) (RationalInterval.mem_point _)) ht
  intro i
  apply RationalInterval.pad_mem (hcenter i)
  have hcoord := norm_le_pi_norm (coverFlow t x-coverFlow t (rationalVector c.input.center)) i
  rw [Real.norm_eq_abs] at hcoord
  exact hcoord.trans (by exact_mod_cast hdiff)

/-- Whole-time functional speed from the same accepted endpoint chain. -/
theorem trace_speed {m : ℕ} (D : Doubleton m) (cs : List (DoubletonEndpoint m))
    (hc : DoubletonEndpointTrace.Accepted D cs) (hne : cs ≠ [])
    (ℓ : Space →L[ℝ] ℝ) (v : ℝ)
    (hs : ∀ c ∈ cs, ∀ (ξ : Fin m → ℝ) (x : Space), c.input.MemAt ξ x →
      ∀ t ∈ Icc 0 (c.position.time : ℝ), v ≤ ℓ (field (coverFlow t x)))
    {ξ : Fin m → ℝ} {x : Space} (hx : D.MemAt ξ x) {t : ℝ}
    (ht : t ∈ Icc 0 (DoubletonEndpointTrace.elapsed cs : ℝ)) :
    v ≤ ℓ (field (coverFlow t x)) := by
  induction cs generalizing D x t with
  | nil => exact (hne rfl).elim
  | cons c cs ih =>
    obtain ⟨hD,hc,hcs⟩ := hc
    rw [hD] at hx
    by_cases hfirst : t ≤ (c.position.time : ℝ)
    · exact hs c (by simp) ξ x hx t ⟨ht.1,hfirst⟩
    · have htail : cs ≠ [] := by
        intro he
        subst cs
        simp only [DoubletonEndpointTrace.elapsed,Rat.cast_add,Rat.cast_zero,add_zero] at ht
        exact hfirst ht.2
      have htime : t-(c.position.time : ℝ) ∈ Icc 0 (DoubletonEndpointTrace.elapsed cs : ℝ) := by
        simp only [DoubletonEndpointTrace.elapsed,Rat.cast_add] at ht
        constructor <;> linarith [ht.2]
      have hh := ih c.output hcs htail (fun d hd => hs d (by simp [hd])) (c.sound hc hx) htime
      have he : coverFlow (t-(c.position.time : ℝ)) (coverFlow (c.position.time : ℝ) x)=coverFlow t x := by
        rw [← Flow.map_add]
        congr 1
        ring
      simpa only [he] using hh

end ABCFlow.ShortFlowTube
