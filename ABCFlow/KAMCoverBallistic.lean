/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMConjugacyDeckLift
import ABCFlow.DoublyPeriodicRange
import Mathlib.Analysis.Normed.Group.Bounded

/-! Compact periodic correction of the actual inverse cover yields a
uniform bounded displacement error and the continuous-time physical drift. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)
variable (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
variable (hL : range (L.physicalCircle ρ) ⊆ C.domain)
variable (hR : range (C.sectionCircle L) ⊆ R.domain)
variable (Q : RotationRoofData (C.circleReturnData L R hρ hL hR) ω)

def conjugacyCoverCorrection (q : ℝ × ℝ) : Space :=
  C.conjugacyInverseCover L R hρ hL hR Q q-q.2 • deck (winding c)

theorem conjugacyCoverCorrection_identity (q : ℝ × ℝ) (t : ℝ) :
    coverFlow t (C.conjugacyInverseCover L R hρ hL hR Q q)-
      C.conjugacyInverseCover L R hρ hL hR Q q-(t/Q.mean) • deck (winding c)=
    C.conjugacyCoverCorrection L R hρ hL hR Q (q.1+ω*(t/Q.mean),q.2+t/Q.mean)-
      C.conjugacyCoverCorrection L R hρ hL hR Q q := by
  unfold conjugacyCoverCorrection
  rw [C.conjugacyInverseCover_flow]
  dsimp only
  rw [add_smul]
  abel

variable (ha : ∀ u : ℝ, AnalyticAt ℝ (fun v : ℝ => Q.transfer (Circle.exp v)) u)
include ha

theorem conjugacyCoverCorrection_compact :
    IsCompact (range (C.conjugacyCoverCorrection L R hρ hL hR Q)) := by
  have hg : Continuous (C.conjugacyInverseCover L R hρ hL hR Q) :=
    continuous_iff_continuousAt.mpr
      (fun q => (C.conjugacyInverseCover_analytic L R hρ hL hR Q ha q).continuousAt)
  apply doubly_periodic_compact_range _ (a := 2*Real.pi) (b := 1)
    (mul_pos (by norm_num) Real.pi_pos) (by norm_num : (0:ℝ)<1)
  · intro y x
    dsimp only [conjugacyCoverCorrection]
    rw [C.conjugacyInverseCover_angle_period L R hρ hL hR Q (x,y)]
  · intro x y
    dsimp only [conjugacyCoverCorrection]
    rw [C.conjugacyInverseCover_turn_deck L R hρ hL hR Q (x,y)]
    rw [add_smul,one_smul]
    abel
  · exact hg.sub (continuous_snd.smul continuous_const)

theorem conjugacyCover_displacement_bounded :
    ∃ B : ℝ, ∀ (q : ℝ × ℝ) (t : ℝ),
      ‖coverFlow t (C.conjugacyInverseCover L R hρ hL hR Q q)-
        C.conjugacyInverseCover L R hρ hL hR Q q-(t/Q.mean) • deck (winding c)‖ ≤ B := by
  obtain ⟨M,hM⟩ := (C.conjugacyCoverCorrection_compact L R hρ hL hR Q ha).isBounded.exists_norm_le
  refine ⟨M+M,?_⟩
  intro q t
  rw [C.conjugacyCoverCorrection_identity]
  exact (norm_sub_le _ _).trans (add_le_add (hM _ (mem_range_self _)) (hM _ (mem_range_self _)))

theorem conjugacyInverseCover_average (q : ℝ × ℝ) (i : Fin 3) :
    Tendsto (fun t : ℝ => coverFlow t (C.conjugacyInverseCover L R hρ hL hR Q q) i/t)
      atTop (𝓝 (deck (winding c) i/Q.mean)) := by
  have hK : IsCompact ((fun x : Space => x i+q.2*deck (winding c) i) ''
      range (C.conjugacyCoverCorrection L R hρ hL hR Q)) :=
    (C.conjugacyCoverCorrection_compact L R hρ hL hR Q ha).image
      ((continuous_apply i).add continuous_const)
  apply compact_correction_average hK
  intro t
  refine ⟨C.conjugacyCoverCorrection L R hρ hL hR Q
      (q.1+ω*(t/Q.mean),q.2+t/Q.mean),mem_range_self _,?_⟩
  unfold conjugacyCoverCorrection
  rw [C.conjugacyInverseCover_flow]
  simp only [Pi.sub_apply,Pi.smul_apply,smul_eq_mul]
  ring

end ABCFlow.KAM.NormalFormChartNeighborhood

