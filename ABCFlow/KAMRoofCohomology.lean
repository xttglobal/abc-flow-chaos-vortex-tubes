/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCircleRoof
import ABCFlow.FourierStripOperator
import ABCFlow.FourierReality

/-! The actual roof equation with its literal positive mean. Rotation angles
and periods are radians. A linked bounded strip and rotation estimate remain
explicit inputs; a global physical-time conjugacy is a separate theorem. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm Cohomological
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)

theorem roof_strip_mean_eq {f : ℂ → ℂ}
    (ht : ∀ u : ℝ, f (u : ℂ)=(N.time (C.sectionCircle L (Circle.exp u)) : ℂ)) :
    mean f=(C.circleRoofMean L : ℂ) := by
  simp only [mean,fourierInputCoeff_zero,ht,intervalIntegral.integral_ofReal,
    circleRoofMean,Complex.ofReal_mul,Complex.ofReal_inv,Complex.real_smul,one_div]

theorem circle_roof_cohomology {f : ℂ → ℂ} {s M A : ℝ}
    (hf : StripInput f s M) (hs : 0 < s) (hω : RotationEstimate ω A)
    (ht : ∀ u : ℝ, f (u : ℂ)=(N.time (C.sectionCircle L (Circle.exp u)) : ℂ)) :
    ∃ g : ℝ → ℝ, (∀ u, AnalyticAt ℝ g u) ∧ Function.Periodic g (2*Real.pi) ∧
      (∀ u : ℝ, solve f ω (u : ℂ)=(g u : ℂ)) ∧
      ∀ u, N.time (C.sectionCircle L (Circle.exp u))=
        C.circleRoofMean L+g (u+ω)-g u := by
  obtain ⟨ha,hp,he,_,_⟩ := hf.solve_spec hs hω
  let g : ℝ → ℝ := fun u => (solve f ω (u : ℂ)).re
  have hreal : ∀ u : ℝ, (solve f ω (u : ℂ)).im=0 := by
    intro u
    exact actual_solution_real (fun x _ => by rw [ht]; exact Complex.conj_ofReal _) ω u
  have hm := C.roof_strip_mean_eq L ht
  refine ⟨g,?_,?_,?_,?_⟩
  · intro u
    have hu : (u : ℂ) ∈ strip s := by simpa only [strip,mem_setOf_eq,Complex.ofReal_im,abs_zero] using hs
    exact (Complex.reCLM.analyticAt _).fun_comp
      ((ha _ hu).restrictScalars.fun_comp (Complex.ofRealCLM.analyticAt u))
  · intro u
    have hh := congrArg Complex.re (hp (u : ℂ))
    simpa only [g,Complex.ofReal_add] using hh
  · intro u
    apply Complex.ext
    · rfl
    · simpa only [Complex.ofReal_im] using hreal u
  · intro u
    have hu : (u : ℂ) ∈ strip s := by simpa only [strip,mem_setOf_eq,Complex.ofReal_im,abs_zero] using hs
    have hh := congrArg Complex.re (he (u : ℂ) hu)
    rw [ht,hm] at hh
    simp only [Complex.sub_re,Complex.ofReal_re] at hh
    rw [← Complex.ofReal_add] at hh
    change g (u+ω)-g u=N.time (C.sectionCircle L (Circle.exp u))-C.circleRoofMean L at hh
    linarith

theorem circle_roof_positive_cohomology (R : LocalDiscReturnNeighborhood N)
    (hρ : ρ ≠ 0) (hL : range (L.physicalCircle ρ) ⊆ C.domain)
    (hR : range (C.sectionCircle L) ⊆ R.domain)
    {f : ℂ → ℂ} {s M A : ℝ} (hf : StripInput f s M) (hs : 0 < s)
    (hω : RotationEstimate ω A)
    (ht : ∀ u : ℝ, f (u : ℂ)=(N.time (C.sectionCircle L (Circle.exp u)) : ℂ)) :
    0 < C.circleRoofMean L ∧
      ∃ g : ℝ → ℝ, (∀ u, AnalyticAt ℝ g u) ∧ Function.Periodic g (2*Real.pi) ∧
        ∀ u, N.time (C.sectionCircle L (Circle.exp u))=
          C.circleRoofMean L+g (u+ω)-g u := by
  obtain ⟨g,ha,hp,_,he⟩ := C.circle_roof_cohomology L hf hs hω ht
  exact ⟨C.circle_roof_mean_pos L R hρ hL hR,g,ha,hp,he⟩

end ABCFlow.KAM.NormalFormChartNeighborhood

