/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMUniformMeanBounds
import ABCFlow.KAMEuclideanDriftSpeed
import ABCFlow.KAMCoreRoofIntervals

/-! Exact recorded mean/scalar-speed bounds on the same constructed family.
The chart is shrunk before choosing the family; no full numerical box claim. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm RecordedRate
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {Ω : Set ℝ}

def FamilyRecordedRates (S : InvariantLiftFamily (scaledPhysicalMap K ρ) F Ω)
    (narrow : Bool) : Prop :=
  ∀ η : Ω, C.circleRoofMean (S.data η) ∈ Icc (roofLo c narrow) (roofHi c narrow) ∧
    2*Real.pi/C.circleRoofMean (S.data η) ∈ Icc (speedLo c) (speedHi c) ∧
    euclideanDriftSpeed c (C.circleRoofMean (S.data η))=
      euclideanFactor c*(2*Real.pi/C.circleRoofMean (S.data η)) ∧
    euclideanDriftSpeed c (C.circleRoofMean (S.data η)) ∈
      Icc (euclideanFactor c*speedLo c) (euclideanFactor c*speedHi c)

theorem family_recorded_rates (S : InvariantLiftFamily (scaledPhysicalMap K ρ) F Ω)
    (narrow : Bool)
    (hm : ∀ η : Ω, C.circleRoofMean (S.data η) ∈ Icc (roofLo c narrow) (roofHi c narrow)) :
    C.FamilyRecordedRates S narrow := by
  intro η
  exact ⟨hm η,scalar_speed_bounds (hm η),
    euclidean_drift_speed_eq c ((roofLo_pos c narrow).trans_le (hm η).1),
    euclidean_drift_speed_bounds (hm η)⟩

theorem uniform_recorded_rate_families (R : LocalDiscReturnNeighborhood N)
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
              C'.FamilyRecordedRates S' narrow := by
  obtain ⟨C',hsub,hpos,hroof,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,hfamilies⟩ :=
    C.uniform_mean_bounded_families R e he hzero hm he0 D hs hτ hK hr
      (certified_period_interior hT narrow).1 (certified_period_interior hT narrow).2
  refine ⟨C',hsub,hpos,hroof,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,?_⟩
  intro t ht htt0
  obtain ⟨P,S',hbottom,htop,G',hsolid,hcoh,hlinear,hanalytic,hdense,hballistic,hmeans⟩ :=
    hfamilies t ht htt0
  exact ⟨P,S',hbottom,htop,G',hsolid,hcoh,hlinear,hanalytic,hdense,hballistic,
    C'.family_recorded_rates S' narrow hmeans⟩

end ABCFlow.KAM.NormalFormChartNeighborhood

