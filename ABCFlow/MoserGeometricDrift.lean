/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserActualSymmetries
import ABCFlow.MoserActualGraphZero
import ABCFlow.MoserAffineDrift

/-! Geometric drift control for the same constructed conjugate. The original
planar chart and its intersection property remain explicit. Every real inner
radial slice has a zero; this is used to bound the actual affine mean drift. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser
open Cohomological RealPair

def stepResidualBound (Kf Kg C γ r s t b η β : ℝ) (κ ℓ : ℝ≥0) : ℝ :=
  ((κ : ℝ)*(|γ| * β+(Kg+(Kg/(b+η))*β))+
    (ℓ : ℝ)*max (uValue Kf Kg C γ r s t) (vValue Kf Kg C γ r s)+
    2*Kg*β^2/(b+η-β)^2)/(1-(κ : ℝ))

theorem actual_geometric_drift {f g : (ℂ × ℂ) → ℂ}
    {ω γ ν y₀ r s t b a d α β Kf Kg C η ρ δ ε : ℝ} {P : Set ℂ} {κ ℓ : ℝ≥0}
    {K : ℂ → ℂ}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P)
    (hfr : RealOn f (strip r×ˢP)) (hgr : RealOn g (strip r×ˢP))
    (hP : IsOpen P) (hc : RotationEstimate ω C)
    (hs : 0<s) (hts : t<s) (hsr : s<r) (hw₁ : r-s≤1) (hw₂ : s-t≤1)
    (hη : 0<η) (hball : Metric.closedBall (y₀ : ℂ) (b+η)⊆P)
    (hbound : correctionDerivativeBound Kf Kg C γ r s t η≤(κ : ℝ)) (hκ : κ<1)
    (ha : 0<a) (hd : 0<d) (hρ : 0≤ρ) (hρa : ρ≤t-a) (hρb : ρ≤b-d)
    (hdisp : max (uValue Kf Kg C γ r s t) (vValue Kf Kg C γ r s)≤(1-(κ : ℝ))*ρ)
    (hα : 0<α) (hβ : 0<β) (hγ : γ≠0)
    (hangle : (α+uValue Kf Kg C γ r s t)+|γ| * (β+vValue Kf Kg C γ r s)+Kf≤a)
    (hradial : (β+vValue Kf Kg C γ r s)+Kg≤d)
    (hαa : α≤a) (hβd : β≤d) (hω : ω=ν+γ*y₀)
    (hδ : 0<δ) (hwidth : t+δ≤r) (hinput : inputDerivativeBound Kf Kg δ η≤(ℓ : ℝ))
    (hB : vValue Kf Kg C γ r s≤y₀-b)
    (hε : y₀+β+vValue Kf Kg C γ r s≤ε)
    (hinter : ∀ ϱ : Circle → ℝ, Continuous ϱ → (∀ w, 0<ϱ w) → (∀ w, ϱ w<ε) →
      (RadialGeometry.graph ϱ∩K '' RadialGeometry.graph ϱ).Nonempty)
    (hchart : ∀ y : ℝ, |y-y₀|<β → ∀ x : ℝ,
      polarReal (twistMap f g ν γ (changeMap f g ω γ ((x : ℂ),(y : ℂ))))=
        K (polarReal (changeMap f g ω γ ((x : ℂ),(y : ℂ))))) :
    ∃ e : OpenPartialHomeomorph (ℂ × ℂ) (ℂ × ℂ),
      (e : (ℂ × ℂ) → ℂ × ℂ)=changeMap f g ω γ ∧
      e.source=polydomain t b (y₀ : ℂ) ∧
      Set.MapsTo (conjugate e f g ν γ) (polydomain α β (y₀ : ℂ)) e.source ∧
      ContDiffOn ℂ 1 (conjugate e f g ν γ) (polydomain α β (y₀ : ℂ)) ∧
      (∀ p∈polydomain α β (y₀ : ℂ),
        changeMap f g ω γ (conjugate e f g ν γ p)=twistMap f g ν γ (changeMap f g ω γ p) ∧
        ‖driftResidual (conjugate e f g ν γ) ν γ (radialMeanAffine g (y₀ : ℂ)) p‖≤
          stepResidualBound Kf Kg C γ r s t b η β κ ℓ ∧
        (imagPart p=0 → imagPart (conjugate e f g ν γ p)=0) ∧
        conjugate e f g ν γ (translate (2*Real.pi) p)=translate (2*Real.pi) (conjugate e f g ν γ p)) ∧
      (∀ y : ℝ, |y-y₀|<β → ∃ x : ℝ,
        radialResidual (conjugate e f g ν γ) ((x : ℂ),(y : ℂ))=0) ∧
      (∀ z∈Metric.closedBall (y₀ : ℂ) β,
        ‖radialMeanAffine g (y₀ : ℂ) z‖≤3*stepResidualBound Kf Kg C γ r s t b η β κ ℓ) ∧
      (∀ p∈polydomain α β (y₀ : ℂ),
        ‖(angularResidual (conjugate e f g ν γ) ν γ p,radialResidual (conjugate e f g ν γ) p)‖≤
          4*stepResidualBound Kf Kg C γ r s t b η β κ ℓ) := by
  obtain ⟨e,he,hsource,hNmap,hNreg,hdata⟩ :=
    actual_symmetric_residual hf hg hfr hgr hP hc hs hts hsr hw₁ hw₂ hη hball hbound hκ
      ha hd hρ hρa hρb hdisp hα hβ hγ hangle hradial hαa hβd hω hδ hwidth hinput
  have ht : 0<t := by linarith
  have hβb : β≤b := by linarith
  have hres : ∀ p∈polydomain α β (y₀ : ℂ),
      ‖driftResidual (conjugate e f g ν γ) ν γ (radialMeanAffine g (y₀ : ℂ)) p‖≤
        stepResidualBound Kf Kg C γ r s t b η β κ ℓ := fun p hp => (hdata p hp).2.1
  have hzero : ∀ y : ℝ, |y-y₀|<β → ∃ x : ℝ,
      radialResidual (conjugate e f g ν γ) ((x : ℂ),(y : ℂ))=0 := by
    intro y hy
    have hyβ : (y : ℂ)∈Metric.ball (y₀ : ℂ) β := by
      rw [Metric.mem_ball,dist_eq_norm,← Complex.ofReal_sub,Complex.norm_real,Real.norm_eq_abs]
      exact hy
    have hyb : (y : ℂ)∈Metric.ball (y₀ : ℂ) b := Metric.ball_subset_ball hβb hyβ
    have hpx (x : ℝ) : ((x : ℂ),(y : ℂ))∈polydomain α β (y₀ : ℂ) :=
      horizontal_mem hα hyβ x
    have hyε : y+vValue Kf Kg C γ r s<ε := by
      have hh := (abs_lt.mp hy).2
      linarith
    apply actual_graph_radial_zero hf hg hfr hgr hP hc hs hts hsr hw₁ hw₂
      hη hball hbound hκ ht hyb hB hyε hinter e he hsource
      (fun x => hNmap (hpx x))
      (fun x => (hdata _ (hpx x)).2.2.1 (real_point x y))
    · intro x
      rw [congrFun he _,congrFun he _]
      exact (hdata _ (hpx x)).1
    · intro x
      rw [congrFun he _]
      exact hchart y hy x
  refine ⟨e,he,hsource,hNmap,hNreg,hdata,hzero,?_,?_⟩
  · intro z hz
    exact affine_drift_bound_of_radial_zeros hα hβ hres hzero hz
  · intro p hp
    exact residual_bound_of_radial_zeros hα hβ hres hzero hp

end ABCFlow.Moser

