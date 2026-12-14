/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMReturnChartArea
import ABCFlow.AnnularPhysicalArea

/-! Literal analytic invariant circles and positive-area unions for the stored
section return map. One smaller cutoff places the whole family in the chart. -/
set_option autoImplicit false
noncomputable section
open Set MeasureTheory

namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ}
variable {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}

def sectionCircle (_C : NormalFormChartNeighborhood N z H I K)
    (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V) (w : Circle) : Plane :=
  N.normalFormSectionChart z H (L.physicalCircle ρ w)

def sectionParam (_C : NormalFormChartNeighborhood N z H I K)
    (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V) (u : ℝ) : Plane :=
  N.normalFormSectionChart z H (L.physicalParam ρ u)

def sectionUnion (_C : NormalFormChartNeighborhood N z H I K) {Ω : Set ℝ}
    (S : InvariantLiftFamily (scaledPhysicalMap K ρ) F Ω) : Set Plane :=
  N.normalFormSectionChart z H '' S.physicalUnion ρ

variable (C : NormalFormChartNeighborhood N z H I K)
variable (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)

theorem section_circle_continuous (hL : range (L.physicalCircle ρ) ⊆ C.domain) :
    Continuous (C.sectionCircle L) := by
  apply continuous_iff_continuousAt.mpr
  intro w
  exact (C.section_analytic _ (hL ⟨w,rfl⟩)).continuousAt.comp
    (L.physical_circle_continuous ρ).continuousAt

theorem section_circle_embedding (hρ : ρ ≠ 0)
    (hL : range (L.physicalCircle ρ) ⊆ C.domain) :
    Topology.IsClosedEmbedding (C.sectionCircle L) := by
  apply (C.section_circle_continuous L hL).isClosedEmbedding
  intro u v he
  exact L.physical_circle_injective hρ (C.section_injOn (hL ⟨u,rfl⟩) (hL ⟨v,rfl⟩) he)

theorem section_circle_conjugacy (hρ : ρ ≠ 0)
    (hL : range (L.physicalCircle ρ) ⊆ C.domain) (w : Circle) :
    N.returnMap (C.sectionCircle L w)=C.sectionCircle L (w*Circle.exp ω) := by
  unfold sectionCircle
  rw [C.conjugacy _ (hL ⟨w,rfl⟩),L.physical_circle_conjugacy hρ]

theorem section_circle_exp (u : ℝ) : C.sectionCircle L (Circle.exp u)=C.sectionParam L u := by
  unfold sectionCircle sectionParam
  rw [L.physical_circle_exp]

theorem physical_param_mem (hL : range (L.physicalCircle ρ) ⊆ C.domain) (u : ℝ) :
    L.physicalParam ρ u ∈ C.domain := by
  rw [← L.physical_circle_exp ρ u]
  exact hL ⟨Circle.exp u,rfl⟩

theorem section_param_analytic (hL : range (L.physicalCircle ρ) ⊆ C.domain) (u : ℝ) :
    AnalyticAt ℝ (C.sectionParam L) u := by
  have he : AnalyticAt ℝ (L.physicalExtension ρ) (u : ℂ) :=
    (L.physical_extension_analytic ρ (u : ℂ) (L.real_angle_mem u)).restrictScalars
  have hp := he.fun_comp (Complex.ofRealCLM.analyticAt u)
  have hid : (fun v : ℝ => L.physicalExtension ρ (v : ℂ))=L.physicalParam ρ := by
    funext v
    rw [L.physical_extension_trace,L.physical_circle_exp]
  change AnalyticAt ℝ (fun v : ℝ => L.physicalExtension ρ (v : ℂ)) u at hp
  rw [hid] at hp
  exact (C.section_analytic _ (C.physical_param_mem L hL u)).fun_comp hp

theorem section_param_hasDerivAt (hL : range (L.physicalCircle ρ) ⊆ C.domain) (u : ℝ) :
    HasDerivAt (C.sectionParam L)
      (fderiv ℝ (N.normalFormSectionChart z H) (L.physicalParam ρ u)
        ((ρ : ℂ)*deriv L.planarParam u)) u :=
  (C.section_analytic _ (C.physical_param_mem L hL u)).differentiableAt.hasFDerivAt.comp_hasDerivAt
    u (L.physical_param_hasDerivAt ρ u)

theorem section_param_deriv_ne (hρ : ρ ≠ 0)
    (hL : range (L.physicalCircle ρ) ⊆ C.domain) (u : ℝ) :
    deriv (C.sectionParam L) u ≠ 0 := by
  rw [(C.section_param_hasDerivAt L hL u).deriv]
  intro he
  have hj := C.section_derivative_injective (C.physical_param_mem L hL u)
  have hv : (ρ : ℂ)*deriv L.planarParam u=0 := hj (he.trans (map_zero _).symm)
  exact (mul_ne_zero (Complex.ofReal_ne_zero.mpr hρ) (L.planar_param_deriv_ne u)) hv

theorem section_union_eq {Ω : Set ℝ} (S : InvariantLiftFamily (scaledPhysicalMap K ρ) F Ω) :
    C.sectionUnion S=⋃ η : Ω, range (C.sectionCircle (S.data η)) := by
  unfold sectionUnion
  rw [S.physical_union_eq,Set.image_iUnion]
  apply iUnion_congr
  intro η
  ext p
  constructor
  · rintro ⟨q,⟨w,rfl⟩,rfl⟩
    exact ⟨w,rfl⟩
  · rintro ⟨w,rfl⟩
    exact ⟨(S.data η).physicalCircle ρ w,⟨w,rfl⟩,rfl⟩

theorem uniform_section_positive_area_families {α τ s : ℝ}
    (D : ExtensionData K α τ) (hs : 0 < s) (hτ : τ ≠ 0)
    (hK : SmallRadialIntersection K) :
    ∃ A a q t0 : ℝ, 0 < A ∧ 0 < a ∧ 0 < q ∧ q ≤ 1 ∧
      0 < t0 ∧ t0 ≤ 1/2 ∧ a+16*q ≤ s ∧
      ∀ t : ℝ, 0 < t → t ≤ t0 →
        ∃ P : PerfectInvariantFamily D a q t A,
        ∃ S : InvariantLiftFamily (scaledPhysicalMap K (t^2)) (D.lift (t^2)) P.frequencies,
          S.lowerRadius=1/2 ∧ S.upperRadius=5/2 ∧ S.physicalUnion (t^2) ⊆ C.domain ∧
          0 < volume (C.sectionUnion S) ∧ IsCompact (C.sectionUnion S) ∧
          N.returnMap '' C.sectionUnion S=C.sectionUnion S := by
  obtain ⟨A,a,q,u,hA,ha,hq,hq1,hu,hu2,hwidth,hfamilies⟩ :=
    D.uniform_physical_positive_area_families hs hτ hK
  obtain ⟨δ,hδ,hball⟩ := Metric.mem_nhds_iff.mp (C.isOpen.mem_nhds C.zero_mem)
  refine ⟨A,a,q,min u (δ/(1+5)),hA,ha,hq,hq1,
    lt_min hu (div_pos hδ (by norm_num)),(min_le_left _ _).trans hu2,hwidth,?_⟩
  intro t ht htt0
  have htu := htt0.trans (min_le_left _ _)
  obtain ⟨P,S,hlo,hup,harea,hcompact,hinvar,hann⟩ := hfamilies t ht htu
  have ht1 : t ≤ 1 := by linarith [htu.trans hu2]
  have hcap : 5*t^2 ≤ δ := power_cap_of_linear_cap (by norm_num) ht.le ht1
    (htt0.trans (min_le_right _ _)) 1
  have hcontain : S.physicalUnion (t^2) ⊆ C.domain := by
    intro w hw
    apply hball
    simp only [Metric.mem_ball,dist_zero_right]
    have hh := (hann w hw).2
    linarith
  exact ⟨P,S,hlo,hup,hcontain,C.section_image_positive_area hcontain harea,
    C.section_image_compact hcontain hcompact,C.section_image_invariant hcontain hinvar⟩

end ABCFlow.KAM.NormalFormChartNeighborhood

