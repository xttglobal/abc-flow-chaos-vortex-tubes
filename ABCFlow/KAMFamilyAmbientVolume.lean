/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMFlowBoxVolume
import ABCFlow.KAMAnalyticTorus

/-! The literal selected KAM tube union is compact and has positive physical
volume. Compactness uses the stored roof over the whole section union, without
continuity of the frequency-indexed choices. Actual nonzero twist stays explicit. -/
set_option autoImplicit false
noncomputable section
open Set Filter MeasureTheory
open scoped Topology
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {Ω : Set ℝ}
variable (S : InvariantLiftFamily (scaledPhysicalMap K ρ) F Ω)

def familyTubeUnion (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (G : C.FamilyGeometry S R.domain) : Set Torus :=
  ⋃ η : Ω, (C.familyCircleReturnData S R hρ G η).flowTube

def normalizedSectionStrip (p : C.sectionUnion S × Icc (0 : ℝ) 1) : Torus :=
  torusFlow (p.2.val * N.time p.1.val) (physicalSection c p.1.val)

theorem section_time_analytic {w : ℂ} (hw : w ∈ C.domain) :
    AnalyticAt ℝ N.time (N.normalFormSectionChart z H w) := by
  have ha := C.area_mem w hw
  apply N.time_analytic_at_source (N.normalFormSectionChart_mem_source z H ha)
  change N.straightening (N.straightening.symm (N.normalFormAreaChart z H w)) ∈ N.domain
  rwa [N.straightening.right_inv (N.domain_straightening ha)]

theorem family_time_continuous {U : Set Plane} (G : C.FamilyGeometry S U) :
    ContinuousOn N.time (C.sectionUnion S) := by
  rintro u ⟨w,hw,rfl⟩
  exact (C.section_time_analytic (G.physical_mem hw)).continuousAt.continuousWithinAt

theorem normalizedSectionStrip_range (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (G : C.FamilyGeometry S R.domain) :
    range (C.normalizedSectionStrip S)=C.familyTubeUnion S R hρ G := by
  ext y
  constructor
  · rintro ⟨⟨u,v⟩,rfl⟩
    have hu : u.val ∈ ⋃ η : Ω, range (C.sectionCircle (S.data η)) :=
      (C.section_union_eq S).subset u.property
    obtain ⟨η,w,hw⟩ := mem_iUnion.mp hu
    let Dη := C.familyCircleReturnData S R hρ G η
    have hroof : Dη.roof w=N.time u.val := by
      change N.time (C.sectionCircle (S.data η) w)=N.time u.val
      rw [hw]
    have hpos : 0 < N.time u.val := hroof ▸ Dη.roof_pos w
    apply mem_iUnion.mpr
    refine ⟨η,⟨⟨(w,v.val * N.time u.val),?_,?_⟩,?_⟩⟩
    · exact mul_nonneg v.property.1 hpos.le
    · change v.val * N.time u.val ≤ Dη.roof w
      rw [hroof]
      exact (mul_le_mul_of_nonneg_right v.property.2 hpos.le).trans_eq (one_mul _)
    · change torusFlow (v.val * N.time u.val)
        (physicalSection c (C.sectionCircle (S.data η) w))=_
      rw [hw]
      rfl
  · intro hy
    obtain ⟨η,q,hq⟩ := mem_iUnion.mp hy
    let Dη := C.familyCircleReturnData S R hρ G η
    have hu : C.sectionCircle (S.data η) q.val.1 ∈ C.sectionUnion S := by
      rw [C.section_union_eq S]
      exact mem_iUnion.mpr ⟨η,⟨q.val.1,rfl⟩⟩
    have hpos := Dη.roof_pos q.val.1
    refine ⟨(⟨_,hu⟩,⟨q.val.2 / Dη.roof q.val.1,
      div_nonneg q.property.1 hpos.le,(div_le_one hpos).mpr q.property.2⟩),?_⟩
    change torusFlow ((q.val.2 / Dη.roof q.val.1) * Dη.roof q.val.1)
      (Dη.point q.val.1)=y
    rw [div_mul_cancel₀ _ hpos.ne']
    exact hq

theorem familyTubeUnion_compact (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (G : C.FamilyGeometry S R.domain) : IsCompact (C.familyTubeUnion S R hρ G) := by
  letI : CompactSpace (C.sectionUnion S) := isCompact_iff_compactSpace.mp G.compact
  letI : CompactSpace (Icc (0 : ℝ) 1) := isCompact_iff_compactSpace.mp isCompact_Icc
  have ht : Continuous (fun p : C.sectionUnion S × Icc (0 : ℝ) 1 =>
      p.2.val * N.time p.1.val) :=
    (continuous_subtype_val.comp continuous_snd).mul
      ((C.family_time_continuous S G).restrict.comp continuous_fst)
  have hx : Continuous (fun p : C.sectionUnion S × Icc (0 : ℝ) 1 =>
      physicalSection c p.1.val) :=
    (physicalSection_continuous c).comp (continuous_subtype_val.comp continuous_fst)
  have hf : Continuous (C.normalizedSectionStrip S) := torusFlow.continuous ht hx
  rw [← C.normalizedSectionStrip_range S R hρ G]
  exact isCompact_range hf

theorem physicalShortImage_subset_family (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (G : C.FamilyGeometry S R.domain) (δ : ℝ) :
    physicalShortImage c δ (C.sectionUnion S) ⊆ C.familyTubeUnion S R hρ G := by
  rintro y ⟨q,hq,rfl⟩
  have hu := (sectionSlab_mem hq).2
  rw [C.section_union_eq S] at hu
  obtain ⟨η,w,hw⟩ := mem_iUnion.mp hu
  let Dη := C.familyCircleReturnData S R hρ G η
  have hpoint : Dη.point w ∈ Dη.flowTube :=
    ⟨⟨(w,0),le_rfl,(Dη.roof_pos w).le⟩,Flow.map_zero_apply torusFlow _⟩
  apply mem_iUnion.mpr
  refine ⟨η,?_⟩
  change project (Real.pi • flowout c q) ∈ Dη.flowTube
  rw [physical_flowout_project,← hw]
  exact Dη.flowTube_invariant (q 0) hpoint

theorem familyTubeUnion_positive (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (G : C.FamilyGeometry S R.domain) (B : ShortFlowBox c m)
    (hB : C.sectionUnion S ⊆ B.domain) :
    0 < (volume : Measure Torus) (C.familyTubeUnion S R hρ G) :=
  (B.positive_volume G.compact hB G.positive).trans_le
    (measure_mono (C.physicalShortImage_subset_family S R hρ G B.duration))

theorem uniform_positive_volume_analytic_tori (R : LocalDiscReturnNeighborhood N)
    (hm : m ∈ fluxBox c) {α τ s : ℝ} (D : ExtensionData K α τ)
    (hs : 0 < s) (hτ : τ ≠ 0) (hK : SmallRadialIntersection K) :
    ∃ C' : NormalFormChartNeighborhood N z H I K, C'.domain ⊆ C.domain ∧
      ∃ A a q t0 : ℝ, 0 < A ∧ 0 < a ∧ 0 < q ∧ q ≤ 1 ∧
        0 < t0 ∧ t0 ≤ 1/2 ∧ a+16*q ≤ s ∧
        ∀ (t : ℝ) (ht : 0 < t), t ≤ t0 →
          ∃ P : PerfectInvariantFamily D a q t A,
          ∃ S' : InvariantLiftFamily (scaledPhysicalMap K (t^2)) (D.lift (t^2)) P.frequencies,
            S'.lowerRadius=1/2 ∧ S'.upperRadius=5/2 ∧
            ∃ G : C'.FamilyGeometry S' R.domain,
              IsCompact (C'.familyTubeUnion S' R (pow_pos ht 2).ne' G) ∧
              0 < (volume : Measure Torus) (C'.familyTubeUnion S' R (pow_pos ht 2).ne' G) ∧
              ∀ η : P.frequencies, Nonempty (EmbeddedAnalyticInvariantTorus
                (C'.familyCircleReturnData S' R (pow_pos ht 2).ne' G η).flowTube) := by
  obtain ⟨B⟩ := shortFlowBox_exists c m (density_pos_on_fluxBox c hm)
  obtain ⟨C',hsub,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,hfamilies⟩ :=
    C.uniform_neighborhood_families D hs hτ hK
      (inter_mem B.domain_nhds (inter_mem R.domain_nhds (positive_density_nhds c hm)))
  refine ⟨C',hsub,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,?_⟩
  intro t ht htt0
  obtain ⟨P,S',hlo,hup,G0⟩ := hfamilies t ht htt0
  have Gpos := FamilyGeometry.mono C' S' G0 inter_subset_right
  have G := FamilyGeometry.mono C' S' Gpos inter_subset_left
  refine ⟨P,S',hlo,hup,G,C'.familyTubeUnion_compact S' R (pow_pos ht 2).ne' G,
    C'.familyTubeUnion_positive S' R (pow_pos ht 2).ne' G B (fun u hu => (G0.section_mem hu).1),?_⟩
  exact fun η => C'.family_analytic_torus S' R (pow_pos ht 2).ne' Gpos η

end ABCFlow.KAM.NormalFormChartNeighborhood
