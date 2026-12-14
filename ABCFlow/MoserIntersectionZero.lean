/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserPolarSeparation

/-! Exact intersection transport and an original-input positive-radius budget.
The original planar chart equation remains an explicit hypothesis. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser
open Cohomological

theorem changeMap_radial_pos {f g : (ℂ × ℂ) → ℂ}
    {ω γ r s t b c Kf Kg C η : ℝ} {P : Set ℂ}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P) (hc : RotationEstimate ω C)
    (hs : 0<s) (hts : t<s) (hsr : s<r) (hw₁ : r-s≤1) (hw₂ : s-t≤1)
    (hη : 0<η) (hball : Metric.closedBall (c : ℂ) (b+η)⊆P)
    (hB : vValue Kf Kg C γ r s≤c-b) {p : ℂ × ℂ}
    (hp : p∈polydomain t b (c : ℂ)) : 0<(changeMap f g ω γ p).2.re := by
  have hy : p.2∈P := moving_parameter_disk hball hp.2 (Metric.mem_closedBall_self hη.le)
  have hb := correction_bounds (γ := γ) (hf.slice hy) (hg.slice hy)
    hc hs hts hsr hw₁ hw₂ hp.1.le
  have hv : |(correction f g ω γ p).2.re|≤vValue Kf Kg C γ r s :=
    (Complex.abs_re_le_norm _).trans hb.2.1
  have hd : ‖p.2-(c : ℂ)‖<b := by
    simpa only [Metric.mem_ball,dist_eq_norm] using hp.2
  have hr : |p.2.re-c|<b := by
    simpa only [Complex.sub_re,Complex.ofReal_re] using
      (Complex.abs_re_le_norm (p.2-(c : ℂ))).trans_lt hd
  have hlow := (abs_lt.mp hr).1
  have hvlow := (abs_le.mp hv).1
  change 0<p.2.re+(correction f g ω γ p).2.re
  linarith

theorem intersection_radial_zero {χ : (ℂ × ℂ) → ℂ}
    {N : (ℂ × ℂ) → ℂ × ℂ} {K : ℂ → ℂ} {S : Set (ℂ × ℂ)} {y : ℝ}
    (hcurve : ∀ x : ℝ, ((x : ℂ),(y : ℂ))∈S)
    (hN : ∀ x : ℝ, N ((x : ℂ),(y : ℂ))∈S)
    (hsemiconj : ∀ x : ℝ, χ (N ((x : ℂ),(y : ℂ)))=K (χ ((x : ℂ),(y : ℂ))))
    (hsep : ∀ p∈S, ∀ q∈S, χ p=χ q → p.2=q.2)
    (hinter : (Set.range (fun x : ℝ => χ ((x : ℂ),(y : ℂ))) ∩
      K '' Set.range (fun x : ℝ => χ ((x : ℂ),(y : ℂ)))).Nonempty) :
    ∃ x : ℝ, radialResidual N ((x : ℂ),(y : ℂ))=0 := by
  obtain ⟨z,⟨x',hx'⟩,w,⟨x,hx⟩,hw⟩ := hinter
  change χ ((x : ℂ),(y : ℂ))=w at hx
  change χ ((x' : ℂ),(y : ℂ))=z at hx'
  have he : χ (N ((x : ℂ),(y : ℂ)))=χ ((x' : ℂ),(y : ℂ)) := by
    rw [hsemiconj,hx,hw,hx']
  refine ⟨x,sub_eq_zero.mpr ?_⟩
  exact hsep _ (hN x) ((x' : ℂ),(y : ℂ)) (hcurve x') he

theorem corrected_intersection_zero {f g : (ℂ × ℂ) → ℂ} {ω γ ν a b y : ℝ} {c : ℂ}
    {N : (ℂ × ℂ) → ℂ × ℂ} {K : ℂ → ℂ}
    (e : OpenPartialHomeomorph (ℂ × ℂ) (ℂ × ℂ))
    (he : (e : (ℂ × ℂ) → ℂ × ℂ)=changeMap f g ω γ)
    (hsource : e.source=polydomain a b c)
    (hcurve : ∀ x : ℝ, ((x : ℂ),(y : ℂ))∈e.source)
    (hN : ∀ x : ℝ, N ((x : ℂ),(y : ℂ))∈e.source)
    (hNreal : ∀ x : ℝ, RealPair.imagPart (N ((x : ℂ),(y : ℂ)))=0)
    (hgood : ∀ p∈e.source, RealPair.imagPart p=0 →
      RealPair.imagPart (e p)=0 ∧ 0<(e p).2.re)
    (hconj : ∀ x : ℝ, e (N ((x : ℂ),(y : ℂ)))=
      twistMap f g ν γ (e ((x : ℂ),(y : ℂ))))
    (hchart : ∀ x : ℝ, polarReal (twistMap f g ν γ (e ((x : ℂ),(y : ℂ))))=
      K (polarReal (e ((x : ℂ),(y : ℂ)))))
    (hinter : (Set.range (fun x : ℝ => polarReal (e ((x : ℂ),(y : ℂ)))) ∩
      K '' Set.range (fun x : ℝ => polarReal (e ((x : ℂ),(y : ℂ))))).Nonempty) :
    ∃ x : ℝ, radialResidual N ((x : ℂ),(y : ℂ))=0 := by
  let S := {p∈e.source | RealPair.imagPart p=0}
  apply intersection_radial_zero (S := S)
    (χ := fun p => polarReal (e p)) (K := K)
    (fun x => ⟨hcurve x,RealPair.real_point x y⟩)
    (fun x => ⟨hN x,hNreal x⟩) _ _ hinter
  · intro x
    rw [hconj,hchart]
  · intro p hp q hq hh
    have hgp := hgood p hp.1 hp.2
    have hgq := hgood q hq.1 hq.2
    exact corrected_polar_radial_separation e he hsource hp.1 hq.1
      hgp.1 hgq.1 hgp.2 hgq.2 hh

end ABCFlow.Moser

