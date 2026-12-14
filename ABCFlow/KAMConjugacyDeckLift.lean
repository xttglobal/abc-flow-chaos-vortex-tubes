/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMConjugacyCoverLift

/-! Literal deck identities of the actual inverse cover parametrization.
The winding is derived before projection from the original return equation. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)

def coverSectionCircle (w : Circle) : Space := Real.pi • chart c (C.sectionCircle L w)

theorem circle_cover_return (hρ : ρ ≠ 0)
    (hL : range (L.physicalCircle ρ) ⊆ C.domain) (w : Circle) :
    coverFlow (N.time (C.sectionCircle L w)) (C.coverSectionCircle L w)=
      C.coverSectionCircle L (w*Circle.exp ω)+deck (winding c) := by
  have he := (C.section_return_event (hL ⟨w,rfl⟩)).2.2.self_of_nhds
  change chart c (N.returnMap (C.sectionCircle L w))+scaledDeck (winding c)=
    scaledFlow (N.time (C.sectionCircle L w)) (chart c (C.sectionCircle L w)) at he
  unfold coverSectionCircle
  rw [← pi_smul_scaledFlow,← he,smul_add,pi_smul_scaledDeck,
    C.section_circle_conjugacy L hρ hL w]

variable (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
variable (hL : range (L.physicalCircle ρ) ⊆ C.domain)
variable (hR : range (C.sectionCircle L) ⊆ R.domain)
variable (Q : RotationRoofData (C.circleReturnData L R hρ hL hR) ω)

theorem conjugacyInverseCover_eq (q : ℝ × ℝ) :
    C.conjugacyInverseCover L R hρ hL hR Q q=
      coverFlow (Q.mean*q.2-Q.transfer (Circle.exp (q.1-ω*q.2)))
        (C.coverSectionCircle L (Circle.exp (q.1-ω*q.2))) := by
  unfold conjugacyInverseCover curveFlowout coverSectionParam coverSectionCircle
  rw [C.section_circle_exp]
  rfl

theorem conjugacyInverseCover_angle_period (q : ℝ × ℝ) :
    C.conjugacyInverseCover L R hρ hL hR Q (q.1+2*Real.pi,q.2)=
      C.conjugacyInverseCover L R hρ hL hR Q q := by
  rw [C.conjugacyInverseCover_eq,C.conjugacyInverseCover_eq]
  dsimp only
  have he : q.1+2*Real.pi-ω*q.2=(q.1-ω*q.2)+2*Real.pi := by ring
  rw [he,Circle.periodic_exp]

theorem conjugacyInverseCover_turn_deck (q : ℝ × ℝ) :
    C.conjugacyInverseCover L R hρ hL hR Q (q.1,q.2+1)=
      C.conjugacyInverseCover L R hρ hL hR Q q+deck (winding c) := by
  let v : Circle := Circle.exp (q.1-ω*(q.2+1))
  have hv : v*Circle.exp ω=Circle.exp (q.1-ω*q.2) := by
    rw [← Circle.exp_add]
    congr 1
    ring
  have hr := Q.roof_eq v
  rw [hv] at hr
  change N.time (C.sectionCircle L v)=Q.mean+Q.transfer (Circle.exp (q.1-ω*q.2))-Q.transfer v at hr
  have ht : Q.mean*(q.2+1)-Q.transfer v=
      (Q.mean*q.2-Q.transfer (Circle.exp (q.1-ω*q.2)))+N.time (C.sectionCircle L v) := by
    rw [hr]
    ring
  rw [C.conjugacyInverseCover_eq,C.conjugacyInverseCover_eq]
  change coverFlow (Q.mean*(q.2+1)-Q.transfer v) (C.coverSectionCircle L v)=_
  rw [ht,Flow.map_add,C.circle_cover_return L hρ hL v,coverFlow_deck,hv]

theorem conjugacyInverseCover_flow (q : ℝ × ℝ) (t : ℝ) :
    C.conjugacyInverseCover L R hρ hL hR Q (q.1+ω*(t/Q.mean),q.2+t/Q.mean)=
      coverFlow t (C.conjugacyInverseCover L R hρ hL hR Q q) := by
  rw [C.conjugacyInverseCover_eq,C.conjugacyInverseCover_eq]
  dsimp only
  have hangle : q.1+ω*(t/Q.mean)-ω*(q.2+t/Q.mean)=q.1-ω*q.2 := by ring
  rw [hangle]
  have ht : Q.mean*(q.2+t/Q.mean)-Q.transfer (Circle.exp (q.1-ω*q.2))=
      t+(Q.mean*q.2-Q.transfer (Circle.exp (q.1-ω*q.2))) := by
    rw [mul_add,mul_div_cancel₀ _ Q.mean_pos.ne']
    ring
  rw [ht,Flow.map_add]

end ABCFlow.KAM.NormalFormChartNeighborhood

