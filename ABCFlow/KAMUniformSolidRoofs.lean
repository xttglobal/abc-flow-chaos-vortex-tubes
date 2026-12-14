/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMSmallRoofCohomology
import ABCFlow.KAMUniformSolidFamilies

/-! The same localized positive-volume family has invariant solids and
actual analytic roof cohomology. Only the scale cutoff is reduced; the
original nonzero-twist premise and all actual witnesses are retained. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)

theorem uniform_solid_roof_families (R : LocalDiscReturnNeighborhood N)
    (e : OpenPartialHomeomorph ℂ ℂ) (he : (e : ℂ → ℂ)=K) (hzero : K 0=0)
    (hm : m ∈ fluxBox c) (he0 : (0 : ℂ) ∈ e.source)
    {α τ s r : ℝ} (D : ExtensionData K α τ)
    (hs : 0 < s) (hτ : τ ≠ 0) (hK : SmallRadialIntersection K) (hr : 0 < r) :
    ∃ C' : NormalFormChartNeighborhood N z H I K, C'.domain ⊆ C.domain ∧
      (∀ w ∈ C'.domain, 0 < density c (N.normalFormSectionChart z H w)) ∧
      ∃ A a q t0 : ℝ, 0 < A ∧ 0 < a ∧ 0 < q ∧ q ≤ 1 ∧
        0 < t0 ∧ t0 ≤ 1/2 ∧ a+16*q ≤ s ∧
        ∀ (t : ℝ) (ht : 0 < t), t ≤ t0 →
          ∃ P : PerfectInvariantFamily D a q t A,
          ∃ S' : InvariantLiftFamily (scaledPhysicalMap K (t^2)) (D.lift (t^2)) P.frequencies,
            S'.lowerRadius=1/2 ∧ S'.upperRadius=5/2 ∧
            ∃ G' : C'.FilledFamilyGeometry S' R e (pow_pos ht 2).ne' r,
              C'.SolidFamilyGeometry S' R (pow_pos ht 2) e he hzero G' ∧
              ∀ η, C'.HasPositiveRoofCohomology (S'.data η) := by
  obtain ⟨C',hsub,hpositive,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,hfamilies⟩ :=
    C.uniform_solid_families R e he hzero hm he0 D hs hτ hK hr
  obtain ⟨ε,hε,hroofs⟩ := C'.family_roof_cohomology_radius R
  refine ⟨C',hsub,hpositive,A,a,q,min t0 (min 1 ε),hA,ha,hq,hq1,
    lt_min ht0 (lt_min (by norm_num) hε),
    (min_le_left _ _).trans ht02,hwidth,?_⟩
  intro t ht htt0
  have htold : t ≤ t0 := htt0.trans (min_le_left _ _)
  have ht1 : t ≤ 1 := htt0.trans ((min_le_right _ _).trans (min_le_left _ _))
  have htε : t ≤ ε := htt0.trans ((min_le_right _ _).trans (min_le_right _ _))
  have hsmall : t^2 ≤ ε := (by nlinarith : t^2 ≤ t).trans htε
  obtain ⟨P,S',hlo,hup,G',Q⟩ := hfamilies t ht htold
  refine ⟨P,S',hlo,hup,G',Q,?_⟩
  apply hroofs α τ a q t A D P S' ht hsmall hlo hup
  · exact C'.family_circle_mem S' G'.localized.geometry.physical_mem
  · intro η
    rintro p ⟨w,rfl⟩
    exact C'.family_section_circle_mem S' G'.localized.geometry η w

end ABCFlow.KAM.NormalFormChartNeighborhood

