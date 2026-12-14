/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCurveFlowout
import ABCFlow.AnalyticImmersionChart

/-! Same KAM families in an open positive-flux neighborhood, with genuine
local analytic cover patches. The full torus atlas is a separate obligation. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.KAM

theorem positive_density_nhds (c : Core) {m : Plane} (hm : m ∈ fluxBox c) :
    {u | 0 < density c u} ∈ 𝓝 m :=
  (isOpen_lt continuous_const (density_contDiff c 0).continuous).mem_nhds
    (density_pos_on_fluxBox c hm)

namespace NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {Ω : Set ℝ}
variable (S : InvariantLiftFamily (scaledPhysicalMap K ρ) F Ω)

theorem FamilyGeometry.mono {U V : Set Plane} (G : C.FamilyGeometry S U)
    (hUV : U ⊆ V) : C.FamilyGeometry S V :=
  { G with section_mem := G.section_mem.trans hUV }

theorem family_param_density_pos {U : Set Plane}
    (G : C.FamilyGeometry S (U ∩ {u | 0 < density c u})) (η : Ω) (u : ℝ) :
    0 < density c (C.sectionParam (S.data η) u) := by
  have h := (C.family_section_circle_mem S G η (Circle.exp u)).2
  rwa [C.section_circle_exp (S.data η) u] at h

theorem family_cover_patch {U : Set Plane} (hρ : ρ ≠ 0)
    (G : C.FamilyGeometry S (U ∩ {u | 0 < density c u})) (η : Ω) (p : ℝ × ℝ) :
    ∃ B : Set (ℝ × ℝ), ∃ V : Set Space, ∃ L : Space → (ℝ × ℝ),
      IsOpen B ∧ p ∈ B ∧ IsOpen V ∧ curveFlowout (C.coverSectionParam (S.data η)) p ∈ V ∧
      MapsTo (curveFlowout (C.coverSectionParam (S.data η))) B V ∧
      AnalyticOnNhd ℝ (curveFlowout (C.coverSectionParam (S.data η))) B ∧
      AnalyticOnNhd ℝ L V ∧
      (∀ x ∈ B, L (curveFlowout (C.coverSectionParam (S.data η)) x)=x) ∧
      Topology.IsEmbedding (fun x : B => curveFlowout (C.coverSectionParam (S.data η)) x) := by
  have hL := C.family_circle_mem S G.physical_mem η
  exact analytic_surface_patch _ p (C.cover_flowout_analytic (S.data η) hL p)
    (C.cover_flowout_fderiv_injective (S.data η) hρ hL p
      (C.family_param_density_pos S G η p.2))

theorem uniform_transverse_families (R : LocalDiscReturnNeighborhood N)
    (hm : m ∈ fluxBox c) {α τ s : ℝ} (D : ExtensionData K α τ)
    (hs : 0 < s) (hτ : τ ≠ 0) (hK : SmallRadialIntersection K) :
    ∃ C' : NormalFormChartNeighborhood N z H I K, C'.domain ⊆ C.domain ∧
      ∃ A a q t0 : ℝ, 0 < A ∧ 0 < a ∧ 0 < q ∧ q ≤ 1 ∧
        0 < t0 ∧ t0 ≤ 1/2 ∧ a+16*q ≤ s ∧
        ∀ (t : ℝ) (ht : 0 < t), t ≤ t0 →
          ∃ P : PerfectInvariantFamily D a q t A,
          ∃ S' : InvariantLiftFamily (scaledPhysicalMap K (t^2)) (D.lift (t^2)) P.frequencies,
            S'.lowerRadius=1/2 ∧ S'.upperRadius=5/2 ∧
            ∃ G : C'.FamilyGeometry S' (R.domain ∩ {u | 0 < density c u}),
              ∀ η : P.frequencies,
                (∀ p : ℝ × ℝ,
                  Function.Injective (fderiv ℝ (curveFlowout (C'.coverSectionParam (S'.data η))) p)) ∧
                (∀ p : ℝ × ℝ, project (curveFlowout (C'.coverSectionParam (S'.data η)) p) ∈
                  (C'.familyCircleReturnData S' R (pow_pos ht 2).ne'
                    (FamilyGeometry.mono C' S' G inter_subset_left) η).flowTube) := by
  obtain ⟨C',hsub,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,hfamilies⟩ :=
    C.uniform_neighborhood_families D hs hτ hK
      (inter_mem R.domain_nhds (positive_density_nhds c hm))
  refine ⟨C',hsub,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,?_⟩
  intro t ht htt0
  obtain ⟨P,S',hlo,hup,G⟩ := hfamilies t ht htt0
  refine ⟨P,S',hlo,hup,G,?_⟩
  intro η
  have hL := C'.family_circle_mem S' G.physical_mem η
  constructor
  · intro p
    exact C'.cover_flowout_fderiv_injective (S'.data η) (pow_pos ht 2).ne' hL p
      (C'.family_param_density_pos S' G η p.2)
  · intro p
    exact C'.cover_flowout_mem_tube (S'.data η) R (pow_pos ht 2).ne' hL
      (by rintro x ⟨w,rfl⟩; exact (C'.family_section_circle_mem S' G η w).1) p

end NormalFormChartNeighborhood
end ABCFlow.KAM
