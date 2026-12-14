/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMRoofStrip
import ABCFlow.KAMRoofCohomology
import ABCFlow.AnnularInvariantFamily

/-! One small spatial-scale cutoff solves the actual roofs of every member
of the same selected family. Each retained curve uses its own positive strip
width; no new lift is chosen from the existence clause of the perfect family. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm Cohomological
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)

def HasPositiveRoofCohomology {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
    (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V) : Prop :=
  0 < C.circleRoofMean L ∧
    ∃ g : ℝ → ℝ, (∀ u, AnalyticAt ℝ g u) ∧ Function.Periodic g (2*Real.pi) ∧
      ∀ u, N.time (C.sectionCircle L (Circle.exp u))=
        C.circleRoofMean L+g (u+ω)-g u

theorem small_roof_cohomology_radius (R : LocalDiscReturnNeighborhood N) :
    ∃ ε > 0, ∀ (ρ ω : ℝ) (F : (ℂ × ℂ) → ℂ × ℂ) (V : Set (ℂ × ℂ))
      (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V),
      0 < ρ → ρ ≤ ε → 1/2 ≤ L.center-L.displacement →
      L.center+L.displacement ≤ 5/2 →
      range (L.physicalCircle ρ) ⊆ C.domain → range (C.sectionCircle L) ⊆ R.domain →
      ∀ A : ℝ, RotationEstimate ω A → C.HasPositiveRoofCohomology L := by
  obtain ⟨r,hr,M,hM,hstrip⟩ := C.exists_roof_strip_radius
  have hfactor : 0 < 3*Real.exp 2 := mul_pos (by norm_num) (Real.exp_pos 2)
  refine ⟨r/(3*Real.exp 2),div_pos hr hfactor,?_⟩
  intro ρ ω F V L hρ hsmall hlo hup hL hR A hω
  let s := min L.width 1
  have hs : 0 < s := lt_min L.width_pos (by norm_num)
  have hsw : s ≤ L.width := min_le_left _ _
  have hs1 : s ≤ 1 := min_le_right _ _
  have hd : L.displacement ≤ 1 := by linarith
  have hdom : ρ*(L.center+L.displacement)*Real.exp (s+L.displacement) ≤ r := by
    have he : Real.exp (s+L.displacement) ≤ Real.exp 2 := Real.exp_le_exp.mpr (by linarith)
    have hb : ρ*(L.center+L.displacement)*Real.exp (s+L.displacement) ≤
        ρ*(5/2)*Real.exp 2 :=
      mul_le_mul (mul_le_mul_of_nonneg_left hup hρ.le) he
        (Real.exp_pos _).le (by positivity)
    have hscale : ρ*(3*Real.exp 2) ≤ r := (le_div_iff₀ hfactor).mp hsmall
    have hcomp : ρ*(5/2)*Real.exp 2 ≤ ρ*(3*Real.exp 2) := by
      nlinarith [mul_pos hρ (Real.exp_pos 2)]
    exact hb.trans (hcomp.trans hscale)
  obtain ⟨f,hf,ht⟩ := hstrip ρ ω F V L s hρ.le hs hsw hdom
  exact C.circle_roof_positive_cohomology L R hρ.ne' hL hR hf hs hω ht

theorem family_roof_cohomology_radius (R : LocalDiscReturnNeighborhood N) :
    ∃ ε > 0, ∀ (α τ a q t A : ℝ) (D : ExtensionData K α τ)
      (P : PerfectInvariantFamily D a q t A)
      (S : InvariantLiftFamily (scaledPhysicalMap K (t^2)) (D.lift (t^2)) P.frequencies),
      0 < t → t^2 ≤ ε → S.lowerRadius=1/2 → S.upperRadius=5/2 →
      (∀ η, range ((S.data η).physicalCircle (t^2)) ⊆ C.domain) →
      (∀ η, range (C.sectionCircle (S.data η)) ⊆ R.domain) →
      ∀ η, C.HasPositiveRoofCohomology (S.data η) := by
  obtain ⟨ε,hε,hsolve⟩ := C.small_roof_cohomology_radius R
  refine ⟨ε,hε,?_⟩
  intro α τ a q t A D P S ht hsmall hlo hup hC hR η
  apply hsolve (t^2) (η : ℝ) (D.lift (t^2)) (S.domain η) (S.data η)
    (pow_pos ht 2) hsmall _ _ (hC η) (hR η) (A/t^4) (P.rotation η η.property)
  · simpa only [hlo] using S.lower η
  · simpa only [hup] using S.upper η

end ABCFlow.KAM.NormalFormChartNeighborhood

