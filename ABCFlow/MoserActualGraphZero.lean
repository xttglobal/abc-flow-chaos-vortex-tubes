/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserIntersectionZero
import ABCFlow.RadialGraphIntersection

/-! The original-input actual corrected graph supplies a radial residual zero
from the original planar intersection property. The actual annular chart and
same-inverse conjugacy/domain/reality gates are retained explicitly. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser
open Cohomological

theorem actual_graph_radial_zero {f g : (ℂ × ℂ) → ℂ}
    {ω γ ν r s t b c Kf Kg C η y ε : ℝ} {P : Set ℂ} {κ : ℝ≥0}
    {N : (ℂ × ℂ) → ℂ × ℂ} {K : ℂ → ℂ}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P)
    (hfr : RealOn f (strip r×ˢP)) (hgr : RealOn g (strip r×ˢP))
    (hP : IsOpen P) (hc : RotationEstimate ω C)
    (hs : 0<s) (hts : t<s) (hsr : s<r) (hw₁ : r-s≤1) (hw₂ : s-t≤1)
    (hη : 0<η) (hball : Metric.closedBall (c : ℂ) (b+η)⊆P)
    (hbound : correctionDerivativeBound Kf Kg C γ r s t η≤(κ : ℝ)) (hκ : κ<1)
    (ht : 0<t) (hy : (y : ℂ)∈Metric.ball (c : ℂ) b)
    (hB : vValue Kf Kg C γ r s≤c-b) (hε : y+vValue Kf Kg C γ r s<ε)
    (hinter : ∀ ρ : Circle → ℝ, Continuous ρ → (∀ w, 0<ρ w) → (∀ w, ρ w<ε) →
      (RadialGeometry.graph ρ∩K '' RadialGeometry.graph ρ).Nonempty)
    (e : OpenPartialHomeomorph (ℂ × ℂ) (ℂ × ℂ))
    (he : (e : (ℂ × ℂ) → ℂ × ℂ)=changeMap f g ω γ)
    (hsource : e.source=polydomain t b (c : ℂ))
    (hN : ∀ x : ℝ, N ((x : ℂ),(y : ℂ))∈e.source)
    (hNreal : ∀ x : ℝ, RealPair.imagPart (N ((x : ℂ),(y : ℂ)))=0)
    (hconj : ∀ x : ℝ, e (N ((x : ℂ),(y : ℂ)))=
      twistMap f g ν γ (e ((x : ℂ),(y : ℂ))))
    (hchart : ∀ x : ℝ, polarReal (twistMap f g ν γ (e ((x : ℂ),(y : ℂ))))=
      K (polarReal (e ((x : ℂ),(y : ℂ))))) :
    ∃ x : ℝ, radialResidual N ((x : ℂ),(y : ℂ))=0 := by
  obtain ⟨ρ,hρ,hρb,hρeq⟩ := actual_horizontal_graph hf hg hfr hgr hP hc hs hts hsr hw₁ hw₂
    hη hball hbound hκ ht hy
  have hyc : |y-c|<b := by
    simpa only [Metric.mem_ball,dist_eq_norm,← Complex.ofReal_sub,Complex.norm_real,
      Real.norm_eq_abs] using hy
  have hylo := (abs_lt.mp hyc).1
  have hpos : ∀ w, 0<ρ w := by
    intro w
    have hh := (hρb w).1
    linarith
  have hupp : ∀ w, ρ w<ε := fun w => ((hρb w).2).trans_lt hε
  have hi := hinter ρ hρ hpos hupp
  have hgraph : Set.range (fun x : ℝ => polarReal (e ((x : ℂ),(y : ℂ))))=
      RadialGeometry.graph ρ := by simpa only [he] using hρeq
  rw [← hgraph] at hi
  apply corrected_intersection_zero e he hsource _ hN hNreal _ hconj hchart hi
  · intro x
    rw [hsource]
    exact horizontal_mem ht hy x
  · intro p hp hpr
    have hp' : p∈polydomain t b (c : ℂ) := by rwa [← hsource]
    have hyP : p.2∈P := moving_parameter_disk hball hp'.2 (Metric.mem_closedBall_self hη.le)
    rw [congrFun he p]
    exact ⟨changeMap_real hfr hgr (hs.trans hsr) hyP hpr,
      changeMap_radial_pos hf hg hc hs hts hsr hw₁ hw₂ hη hball hB hp'⟩

end ABCFlow.Moser

