/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMUniformRecordedRates
import ABCFlow.KAMTubeEquidistribution

/-! Same original analytic, minimal, ballistic solid family, with the unique
invariant probability and every-point physical-time averaging for every retained
roof conjugacy. Literal mean and recorded drift rates are preserved. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm RecordedRate
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {Ω : Set ℝ}

theorem uniform_ergodic_rate_families (R : LocalDiscReturnNeighborhood N)
    (e : OpenPartialHomeomorph ℂ ℂ) (he : (e : ℂ → ℂ)=K) (hzero : K 0=0)
    (hm : m ∈ fluxBox c) (he0 : (0 : ℂ) ∈ e.source)
    {α τ s r : ℝ} (D : ExtensionData K α τ)
    (hs : 0 < s) (hτ : τ ≠ 0) (hK : SmallRadialIntersection K) (hr : 0 < r)
    (hT : CertifiedPeriod c T) (narrow : Bool) :
    ∃ C' : NormalFormChartNeighborhood N z H I K, C'.domain ⊆ C.domain ∧
      (∀ w ∈ C'.domain, 0 < density c (N.normalFormSectionChart z H w)) ∧
      (∀ w ∈ C'.domain, N.time (N.normalFormSectionChart z H w) ∈
        Ioo (roofLo c narrow) (roofHi c narrow)) ∧
      ∃ A a q t0 : ℝ, 0 < A ∧ 0 < a ∧ 0 < q ∧ q ≤ 1 ∧
        0 < t0 ∧ t0 ≤ 1/2 ∧ a+16*q ≤ s ∧
        ∀ (t : ℝ) (ht : 0 < t), t ≤ t0 →
          ∃ P : PerfectInvariantFamily D a q t A,
          ∃ S' : InvariantLiftFamily (scaledPhysicalMap K (t^2)) (D.lift (t^2)) P.frequencies,
            S'.lowerRadius=1/2 ∧ S'.upperRadius=5/2 ∧
            ∃ G' : C'.FilledFamilyGeometry S' R e (pow_pos ht 2).ne' r,
              C'.SolidFamilyGeometry S' R (pow_pos ht 2) e he hzero G' ∧
              (∀ η, C'.HasPositiveRoofCohomology (S'.data η)) ∧
              C'.FamilyPhysicalTimeLinearization S' R (pow_pos ht 2).ne' G'.localized.geometry ∧
              C'.FamilyAnalyticPhysicalTime S' R (pow_pos ht 2).ne' G'.localized.geometry ∧
              (∀ (η : P.frequencies)
                (x : (C'.familyCircleReturnData S' R (pow_pos ht 2).ne' G'.localized.geometry η).flowTube),
                DenseRange (fun u : Ici (0 : ℝ) =>
                  (C'.familyCircleReturnData S' R (pow_pos ht 2).ne' G'.localized.geometry η).tubeFlow u.val x)) ∧
              C'.FamilyBallistic S' R (pow_pos ht 2).ne' G'.localized.geometry ∧
              C'.FamilyRecordedRates S' narrow ∧
              C'.FamilyUniqueEquidistribution S' R (pow_pos ht 2).ne' G'.localized.geometry := by
  obtain ⟨C',hsub,hpos,hroof,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,hfamilies⟩ :=
    C.uniform_recorded_rate_families R e he hzero hm he0 D hs hτ hK hr hT narrow
  refine ⟨C',hsub,hpos,hroof,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,?_⟩
  intro t ht htt0
  obtain ⟨P,S',hbottom,htop,G',hsolid,hcoh,hlinear,hanalytic,hdense,hballistic,hrates⟩ :=
    hfamilies t ht htt0
  exact ⟨P,S',hbottom,htop,G',hsolid,hcoh,hlinear,hanalytic,hdense,hballistic,hrates,
    C'.family_unique_equidistribution S' R (pow_pos ht 2).ne' G'.localized.geometry⟩

end ABCFlow.KAM.NormalFormChartNeighborhood

