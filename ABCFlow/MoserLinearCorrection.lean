/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FourierStripOperator

/-! The actual coupled linear correction, retaining the radial integral mean
and the angular twist. The second solve acts on the actual first solution. -/
set_option autoImplicit false
noncomputable section
open MeasureTheory

namespace ABCFlow.Cohomological

def correctionU (f g : ℂ → ℂ) (ω γ : ℝ) (z : ℂ) : ℂ :=
  solve f ω z+(γ : ℂ)*solve (solve g ω) ω z

def correctionV (f g : ℂ → ℂ) (ω γ : ℝ) (z : ℂ) : ℂ :=
  -mean f/(γ : ℂ)+solve g ω z

theorem correction_periodic (f g : ℂ → ℂ) (ω γ : ℝ) :
    Function.Periodic (correctionU f g ω γ) ((2*Real.pi : ℝ) : ℂ) ∧
    Function.Periodic (correctionV f g ω γ) ((2*Real.pi : ℝ) : ℂ) := by
  constructor <;> intro z <;>
    simp only [correctionU,correctionV,solve,solution_periodic _ _ z]

theorem correction_analytic {f g : ℂ → ℂ} {ω γ r s Kf Kg C : ℝ}
    (hf : StripInput f r Kf) (hg : StripInput g r Kg) (hc : RotationEstimate ω C)
    (hs : 0<s) (hsr : s<r) (hw : r-s≤1) :
    ∀ z∈strip s, AnalyticAt ℂ (correctionU f g ω γ) z ∧
      AnalyticAt ℂ (correctionV f g ω γ) z := by
  have hr := hs.trans hsr
  have hF := hf.solve_spec hr hc
  have hG := hg.solve_spec hr hc
  have hGG := (hg.solve_input hr hc hsr hw).solve_spec hs hc
  intro z hz
  exact ⟨(hF.1 z (lt_trans hz hsr)).add (analyticAt_const.mul (hGG.1 z hz)),
    analyticAt_const.add (hG.1 z (lt_trans hz hsr))⟩

theorem correction_equations {f g : ℂ → ℂ} {ω γ r s Kf Kg C : ℝ}
    (hf : StripInput f r Kf) (hg : StripInput g r Kg) (hc : RotationEstimate ω C)
    (hs : 0<s) (hsr : s<r) (hw : r-s≤1) (hγ : γ≠0) :
    ∀ z∈strip s,
      correctionU f g ω γ (z+(ω : ℂ))-correctionU f g ω γ z-
        (γ : ℂ)*correctionV f g ω γ z=f z ∧
      correctionV f g ω γ (z+(ω : ℂ))-correctionV f g ω γ z=g z-mean g := by
  have hr := hs.trans hsr
  have hF := hf.solve_spec hr hc
  have hG := hg.solve_spec hr hc
  have hGG := (hg.solve_input hr hc hsr hw).solve_spec hs hc
  have hγc : (γ : ℂ)≠0 := by exact_mod_cast hγ
  have hcancel : (γ : ℂ)*(-mean f/(γ : ℂ)) = -mean f := by field_simp
  intro z hz
  have hz' : z∈strip r := lt_trans hz hsr
  constructor
  · change (solve f ω (z+(ω : ℂ))+(γ : ℂ)*solve (solve g ω) ω (z+(ω : ℂ)))-
      (solve f ω z+(γ : ℂ)*solve (solve g ω) ω z)-
      (γ : ℂ)*(-mean f/(γ : ℂ)+solve g ω z)=f z
    calc
      _ = (solve f ω (z+(ω : ℂ))-solve f ω z)+
          (γ : ℂ)*(solve (solve g ω) ω (z+(ω : ℂ))-solve (solve g ω) ω z)-
          (γ : ℂ)*solve g ω z+mean f := by rw [mul_add,hcancel]; ring
      _ = f z := by rw [hF.2.2.1 z hz',hGG.2.2.1 z hz,hG.2.2.2.2]; ring
  · change (-mean f/(γ : ℂ)+solve g ω (z+(ω : ℂ)))-
      (-mean f/(γ : ℂ)+solve g ω z)=g z-mean g
    linear_combination hG.2.2.1 z hz'

theorem correction_means {f g : ℂ → ℂ} {ω γ r s t Kf Kg C : ℝ}
    (hf : StripInput f r Kf) (hg : StripInput g r Kg) (hc : RotationEstimate ω C)
    (ht : 0<t) (hts : t<s) (hsr : s<r) (hw₁ : r-s≤1) (hw₂ : s-t≤1) :
    mean (correctionU f g ω γ)=0 ∧ mean (correctionV f g ω γ) = -mean f/(γ : ℂ) := by
  have hs := ht.trans hts
  have hr := hs.trans hsr
  have hF := hf.solve_input hr hc hsr hw₁
  have hG := hg.solve_input hr hc hsr hw₁
  have hGG := hG.solve_input hs hc hts hw₂
  have hmF := (hf.solve_spec hr hc).2.2.2.2
  have hmG := (hg.solve_spec hr hc).2.2.2.2
  have hmGG := (hG.solve_spec hs hc).2.2.2.2
  constructor
  · change mean (fun z => solve f ω z+(γ : ℂ)*solve (solve g ω) ω z)=0
    rw [mean_add (hF.trace_integrable hs) ((hGG.trace_integrable ht).const_mul _),
      mean_const_mul,hmF,hmGG,mul_zero,add_zero]
  · change mean (fun z => -mean f/(γ : ℂ)+solve g ω z) = -mean f/(γ : ℂ)
    rw [mean_add intervalIntegrable_const (hG.trace_integrable hs),mean_const,hmG,add_zero]

end ABCFlow.Cohomological

