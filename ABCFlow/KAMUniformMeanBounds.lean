/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMUniformBallistic
import ABCFlow.KAMCircleMeanBounds

/-! Construct the physical family inside a same-core roof-bounded chart.
Each returned family retains all its original solid and dynamical witnesses. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {Ω : Set ℝ}

theorem family_roof_mean_bounds (S : InvariantLiftFamily (scaledPhysicalMap K ρ) F Ω)
    (hS : S.physicalUnion ρ ⊆ C.domain) {lo hi : ℝ}
    (hb : ∀ w ∈ C.domain, N.time (N.normalFormSectionChart z H w) ∈ Icc lo hi) :
    ∀ η : Ω, C.circleRoofMean (S.data η) ∈ Icc lo hi := by
  intro η
  exact C.circle_roof_mean_bounds_of_domain (S.data η) (C.family_circle_mem S hS η) hb

theorem uniform_mean_bounded_families (R : LocalDiscReturnNeighborhood N)
    (e : OpenPartialHomeomorph ℂ ℂ) (he : (e : ℂ → ℂ)=K) (hzero : K 0=0)
    (hm : m ∈ fluxBox c) (he0 : (0 : ℂ) ∈ e.source)
    {α τ s r lo hi : ℝ} (D : ExtensionData K α τ)
    (hs : 0 < s) (hτ : τ ≠ 0) (hK : SmallRadialIntersection K) (hr : 0 < r)
    (hlo : lo < T) (hhi : T < hi) :
    ∃ C' : NormalFormChartNeighborhood N z H I K, C'.domain ⊆ C.domain ∧
      (∀ w ∈ C'.domain, 0 < density c (N.normalFormSectionChart z H w)) ∧
      (∀ w ∈ C'.domain, N.time (N.normalFormSectionChart z H w) ∈ Ioo lo hi) ∧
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
              (∀ η : P.frequencies, C'.circleRoofMean (S'.data η) ∈ Icc lo hi) := by
  obtain ⟨C₀,hsub₀,hroof₀⟩ := C.exists_restrict_roof_bounds hlo hhi
  obtain ⟨C',hsub,hpos,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,hfamilies⟩ :=
    C₀.uniform_ballistic_minimal_families R e he hzero hm he0 D hs hτ hK hr
  have hroof : ∀ w ∈ C'.domain, N.time (N.normalFormSectionChart z H w) ∈ Ioo lo hi :=
    fun w hw => hroof₀ w (hsub hw)
  refine ⟨C',hsub.trans hsub₀,hpos,hroof,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,?_⟩
  intro t ht htt0
  obtain ⟨P,S',hbottom,htop,G',hsolid,hcoh,hlinear,hanalytic,hdense,hballistic⟩ :=
    hfamilies t ht htt0
  exact ⟨P,S',hbottom,htop,G',hsolid,hcoh,hlinear,hanalytic,hdense,hballistic,
    C'.family_roof_mean_bounds S' G'.localized.geometry.physical_mem
      (fun w hw => ⟨(hroof w hw).1.le,(hroof w hw).2.le⟩)⟩

end ABCFlow.KAM.NormalFormChartNeighborhood

