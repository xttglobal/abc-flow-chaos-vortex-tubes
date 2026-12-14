/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserHorizontalSlices
import ABCFlow.RealAngleGraph
import ABCFlow.CircleRadialLift

/-! The actual change of variables sends a real horizontal line to a continuous
radial graph in the explicit polar bookkeeping map. This identifies exact
ranges; identification with a physical return-map chart is a separate gate. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser
open Cohomological

def polarReal (p : ℂ × ℂ) : ℂ := p.2.re • (Circle.exp p.1.re : ℂ)

theorem graph_of_real_slices {u v : ℝ → ℝ} {κ : ℝ≥0} {Bu Bv : ℝ}
    (hu : LipschitzWith κ u) (hκ : κ<1) (hv : Continuous v)
    (hup : Function.Periodic u (2*Real.pi)) (hvp : Function.Periodic v (2*Real.pi))
    (hub : ∀ x, |u x|≤Bu) (hvb : ∀ x, |v x|≤Bv) (y : ℝ) :
    ∃ ρ : Circle → ℝ, Continuous ρ ∧
      (∀ w, y-Bv≤ρ w ∧ ρ w≤y+Bv) ∧
      Set.range (fun x : ℝ => (y+v x) • (Circle.exp (x+u x) : ℂ))=RadialGeometry.graph ρ := by
  let e := RealAngleGraph.angleEquiv hu hκ hub
  have he (x : ℝ) : e x=x+u x := rfl
  let q := RealAngleGraph.radial e v y
  have hq : Function.Periodic q (2*Real.pi) :=
    RealAngleGraph.radial_periodic e he hup hvp y
  refine ⟨CircleRadialLift.radius hq,
    CircleRadialLift.radius_continuous hq (RealAngleGraph.radial_continuous e hv y),?_,?_⟩
  · exact (CircleRadialLift.forall_radius_iff hq (fun z => y-Bv≤z ∧ z≤y+Bv)).mpr
      (RealAngleGraph.radial_bounds e hvb y)
  · have hr : Set.range (fun x : ℝ => (y+v x) • (Circle.exp (x+u x) : ℂ))=
        Set.range (fun θ : ℝ => q θ • (Circle.exp θ : ℂ)) := by
      ext z
      constructor
      · rintro ⟨x,rfl⟩
        refine ⟨e x,?_⟩
        change (y+v (e.symm (e x))) • (Circle.exp (e x) : ℂ)=
          (y+v x) • (Circle.exp (x+u x) : ℂ)
        rw [e.symm_apply_apply,he]
      · rintro ⟨θ,rfl⟩
        refine ⟨e.symm θ,?_⟩
        change (y+v (e.symm θ)) • (Circle.exp (e.symm θ+u (e.symm θ)) : ℂ)=
          (y+v (e.symm θ)) • (Circle.exp θ : ℂ)
        rw [← he,e.apply_symm_apply]
    exact hr.trans (CircleRadialLift.polar_range hq)

theorem polar_changeMap_real {f g : (ℂ × ℂ) → ℂ} {r ω γ y : ℝ} {P : Set ℂ}
    (hf : RealOn f (strip r×ˢP)) (hg : RealOn g (strip r×ˢP)) (hr : 0<r)
    (hy : (y : ℂ)∈P) (x : ℝ) :
    polarReal (changeMap f g ω γ ((x : ℂ),(y : ℂ)))=
      (y+realV f g ω γ y x) • (Circle.exp (x+realU f g ω γ y x) : ℂ) := by
  rw [changeMap_real_coordinates hf hg hr hy x]
  rfl

theorem actual_horizontal_graph {f g : (ℂ × ℂ) → ℂ}
    {ω γ r s t b c Kf Kg C η y : ℝ} {P : Set ℂ} {κ : ℝ≥0}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P)
    (hfr : RealOn f (strip r×ˢP)) (hgr : RealOn g (strip r×ˢP))
    (hP : IsOpen P) (hc : RotationEstimate ω C)
    (hs : 0<s) (hts : t<s) (hsr : s<r) (hw₁ : r-s≤1) (hw₂ : s-t≤1)
    (hη : 0<η) (hball : Metric.closedBall (c : ℂ) (b+η)⊆P)
    (hbound : correctionDerivativeBound Kf Kg C γ r s t η≤(κ : ℝ)) (hκ : κ<1)
    (ht : 0<t) (hy : (y : ℂ)∈Metric.ball (c : ℂ) b) :
    ∃ ρ : Circle → ℝ, Continuous ρ ∧
      (∀ w, y-vValue Kf Kg C γ r s≤ρ w ∧ ρ w≤y+vValue Kf Kg C γ r s) ∧
      Set.range (fun x : ℝ => polarReal (changeMap f g ω γ ((x : ℂ),(y : ℂ))))=
        RadialGeometry.graph ρ := by
  have hyP : (y : ℂ)∈P := moving_parameter_disk hball hy (Metric.mem_closedBall_self hη.le)
  have hL := real_slices_lipschitz hf hg hP hc hs hts hsr hw₁ hw₂ hη hball hbound ht hy
  have hb := real_slices_bounds (γ := γ) hf hg hc hs hts hsr hw₁ hw₂ ht.le hyP
  have hp := real_slices_periodic f g ω γ y
  obtain ⟨ρ,hρ,hρb,hρeq⟩ := graph_of_real_slices hL.1 hκ hL.2.continuous hp.1 hp.2
    (fun x => (hb x).1) (fun x => (hb x).2) y
  refine ⟨ρ,hρ,hρb,?_⟩
  have heq : (fun x : ℝ => polarReal (changeMap f g ω γ ((x : ℂ),(y : ℂ))))=
      (fun x : ℝ => (y+realV f g ω γ y x) • (Circle.exp (x+realU f g ω γ y x) : ℂ)) := by
    funext x
    exact polar_changeMap_real hfr hgr (hs.trans hsr) hyP x
  rw [heq]
  exact hρeq

end ABCFlow.Moser

