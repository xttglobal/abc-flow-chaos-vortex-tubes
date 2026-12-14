/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMProjectedPatch
import ABCFlow.AnalyticPatchTransition

/-! Embedded analytic invariant tori as exact local surface charts plus the
literal topological torus image. No ambient-volume or roof-linearization claim. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow

/-- Every point has an analytic embedded chart identifying the entire local
surface in one quotient sheet, with an ambient analytic inverse. -/
def IsEmbeddedAnalyticSurface (S : Set Torus) : Prop :=
  ∀ y ∈ S, ∃ F : (ℝ × ℝ) → Space, ∃ p : ℝ × ℝ,
    project (F p)=y ∧ Nonempty (ProjectedAnalyticPatch F S p)

structure EmbeddedAnalyticInvariantTorus (S : Set Torus) where
  parametrization : Circle × Circle → Torus
  embedding : Topology.IsClosedEmbedding parametrization
  image_eq : range parametrization=S
  analytic_surface : IsEmbeddedAnalyticSurface S
  invariant : ∀ t : ℝ, torusFlow t '' S=S

theorem ProjectedAnalyticPatch.fderiv_injective {F : (ℝ × ℝ) → Space}
    {S : Set Torus} {p : ℝ × ℝ} (P : ProjectedAnalyticPatch F S p)
    (x : ℝ × ℝ) (hx : x ∈ P.source) : Function.Injective (fderiv ℝ F x) := by
  have hF := (P.analytic_param x hx).differentiableAt.hasFDerivAt
  have hL := (P.analytic_inverse _ (P.mapsTo hx)).differentiableAt.hasFDerivAt
  have hd := hL.comp x hF
  have he : (fun y => P.inverse (F y)) =ᶠ[𝓝 x] (fun y => y) := by
    filter_upwards [P.source_open.mem_nhds hx] with y hy
    exact P.left_inverse y hy
  have hid : HasFDerivAt (fun y => P.inverse (F y)) (ContinuousLinearMap.id ℝ (ℝ × ℝ)) x :=
    (hasFDerivAt_id (𝕜 := ℝ) x).congr_of_eventuallyEq he
  have hder := hd.unique hid
  intro v w hvw
  have h := congrArg (fderiv ℝ P.inverse (F x)) hvw
  change ((fderiv ℝ P.inverse (F x)).comp (fderiv ℝ F x)) v=
    ((fderiv ℝ P.inverse (F x)).comp (fderiv ℝ F x)) w at h
  rw [hder] at h
  exact h

theorem curveFlowout_time_direction (j : ℝ → Space) (p : ℝ × ℝ)
    (hj : AnalyticAt ℝ j p.2) :
    fderiv ℝ (curveFlowout j) p (1,0)=field (curveFlowout j p) := by
  have hF : HasFDerivAt (curveFlowout j) (fderiv ℝ (curveFlowout j) p) p :=
    (curveFlowout_analyticAt j p.1 p.2 hj).differentiableAt.hasFDerivAt
  have ht : HasDerivAt (fun s : ℝ => (s,p.2)) (1,0) p.1 :=
    (hasDerivAt_id p.1).prodMk (hasDerivAt_const p.1 p.2)
  have hc := hF.comp_hasDerivAt p.1 ht
  change HasDerivAt (fun s => coverFlow s (j p.2)) _ p.1 at hc
  exact hc.unique (coverFlow_hasDerivAt (j p.2) p.1)

namespace KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)

theorem circle_analytic_torus (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (hL : range (L.physicalCircle ρ) ⊆ C.domain)
    (hR : range (C.sectionCircle L) ⊆ R.domain)
    (hpos : ∀ u, 0 < density c (C.sectionParam L u)) :
    Nonempty (EmbeddedAnalyticInvariantTorus (C.circleReturnData L R hρ hL hR).flowTube) := by
  let D := C.circleReturnData L R hρ hL hR
  have hrot : ∀ w, D.baseMap w=w*Circle.exp ω := fun _ => rfl
  refine ⟨⟨D.physicalTorusEmbedding ω hrot,D.physicalTorusEmbedding_closed ω hrot,
    D.physicalTorusEmbedding_range ω hrot,?_,D.flowTube_image_eq⟩⟩
  intro y hy
  obtain ⟨p,hp,hpatch⟩ := C.projected_patches_cover L R hρ hL hR hpos y hy
  exact ⟨curveFlowout (C.coverSectionParam L),p,hp,hpatch⟩

variable {Ω : Set ℝ} (S : InvariantLiftFamily (scaledPhysicalMap K ρ) F Ω)

theorem family_analytic_torus (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (G : C.FamilyGeometry S (R.domain ∩ {u | 0 < density c u})) (η : Ω) :
    Nonempty (EmbeddedAnalyticInvariantTorus
      (C.familyCircleReturnData S R hρ (FamilyGeometry.mono C S G inter_subset_left) η).flowTube) :=
  C.circle_analytic_torus (S.data η) R hρ (C.family_circle_mem S G.physical_mem η)
    (by rintro x ⟨w,rfl⟩; exact (C.family_section_circle_mem S G η w).1)
    (C.family_param_density_pos S G η)

theorem uniform_analytic_tori (R : LocalDiscReturnNeighborhood N)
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
              ∀ η : P.frequencies, Nonempty (EmbeddedAnalyticInvariantTorus
                (C'.familyCircleReturnData S' R (pow_pos ht 2).ne'
                  (FamilyGeometry.mono C' S' G inter_subset_left) η).flowTube) := by
  obtain ⟨C',hsub,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,hfamilies⟩ :=
    C.uniform_transverse_families R hm D hs hτ hK
  refine ⟨C',hsub,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,?_⟩
  intro t ht htt0
  obtain ⟨P,S',hlo,hup,G,_⟩ := hfamilies t ht htt0
  exact ⟨P,S',hlo,hup,G,fun η => C'.family_analytic_torus S' R (pow_pos ht 2).ne' G η⟩

end KAM.NormalFormChartNeighborhood
end ABCFlow
