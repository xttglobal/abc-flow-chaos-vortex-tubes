/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMReturnInvariantFamily

/-! Same selected families in arbitrary section neighborhoods, with explicit
circle geometry, exact return events and positive ordinary section area. -/
set_option autoImplicit false
noncomputable section
open Set Filter MeasureTheory
open scoped Topology

namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)

def restrict (U : Set ℂ) (hU : IsOpen U) (h0 : (0 : ℂ) ∈ U) :
    NormalFormChartNeighborhood N z H I K where
  domain := C.domain ∩ U
  isOpen := C.isOpen.inter hU
  zero_mem := ⟨C.zero_mem,h0⟩
  orientation := C.orientation
  change_zero := C.change_zero
  area_mem := fun w hw => C.area_mem w hw.1
  change_analytic := fun w hw => C.change_analytic w hw.1
  inverse_change_analytic := fun w hw => C.inverse_change_analytic w hw.1
  change_left_inverse := fun w hw => C.change_left_inverse w hw.1
  section_analytic := fun w hw => C.section_analytic w hw.1
  inverse_section_analytic := fun w hw => C.inverse_section_analytic w hw.1
  left_inverse := fun w hw => C.left_inverse w hw.1
  conjugacy := fun w hw => C.conjugacy w hw.1

theorem exists_restrict_neighborhood {U : Set Plane} (hU : U ∈ 𝓝 m) :
    ∃ C' : NormalFormChartNeighborhood N z H I K,
      C'.domain ⊆ C.domain ∧ ∀ w ∈ C'.domain, N.normalFormSectionChart z H w ∈ U := by
  have hn : ∀ᶠ w in 𝓝 (0 : ℂ), N.normalFormSectionChart z H w ∈ U :=
    (C.section_analytic 0 C.zero_mem).continuousAt.eventually_mem (by rwa [C.section_zero])
  obtain ⟨V,hV,hVo,hV0⟩ := eventually_nhds_iff.mp hn
  exact ⟨C.restrict V hVo hV0,fun _ hw => hw.1,fun w hw => hV w hw.2⟩

theorem section_return_event {w : ℂ} (hw : w ∈ C.domain) :
    AnalyticAt ℝ (fun v => N.time (N.normalFormSectionChart z H v)) w ∧
      0 < N.time (N.normalFormSectionChart z H w) ∧
      ReturnEquation c N.time N.returnMap (N.normalFormSectionChart z H w) := by
  have hr := N.regular _ (C.area_mem w hw)
  exact ⟨hr.2.2.1.fun_comp (N.normalFormAreaChart_analytic z (C.change_analytic w hw)),
    hr.2.2.2.1,hr.2.2.2.2.1⟩

variable {ρ : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {Ω : Set ℝ}
variable (S : InvariantLiftFamily (scaledPhysicalMap K ρ) F Ω)

theorem family_circle_mem (hS : S.physicalUnion ρ ⊆ C.domain) (ω : Ω) :
    range ((S.data ω).physicalCircle ρ) ⊆ C.domain := by
  intro w hw
  apply hS
  rw [S.physical_union_eq]
  exact mem_iUnion.mpr ⟨ω,hw⟩

structure FamilyGeometry (U : Set Plane) : Prop where
  physical_mem : S.physicalUnion ρ ⊆ C.domain
  section_mem : C.sectionUnion S ⊆ U
  positive : 0 < volume (C.sectionUnion S)
  compact : IsCompact (C.sectionUnion S)
  invariant : N.returnMap '' C.sectionUnion S=C.sectionUnion S
  embedding : ∀ ω : Ω, Topology.IsClosedEmbedding (C.sectionCircle (S.data ω))
  analytic : ∀ (ω : Ω) (u : ℝ), AnalyticAt ℝ (C.sectionParam (S.data ω)) u
  immersion : ∀ (ω : Ω) (u : ℝ), deriv (C.sectionParam (S.data ω)) u ≠ 0
  irrational : ∀ ω : Ω, Irrational ((ω : ℝ)/(2*Real.pi))
  conjugacy : ∀ (ω : Ω) (w : Circle),
    N.returnMap (C.sectionCircle (S.data ω) w)=C.sectionCircle (S.data ω) (w*Circle.exp (ω : ℝ))
  event : ∀ p ∈ C.sectionUnion S, 0 < N.time p ∧ ReturnEquation c N.time N.returnMap p

theorem familyGeometry_of_containment {U : Set Plane} (hρ : ρ ≠ 0)
    (hS : S.physicalUnion ρ ⊆ C.domain)
    (hU : ∀ w ∈ C.domain, N.normalFormSectionChart z H w ∈ U)
    (hp : 0 < volume (C.sectionUnion S)) (hc : IsCompact (C.sectionUnion S))
    (hi : N.returnMap '' C.sectionUnion S=C.sectionUnion S) : C.FamilyGeometry S U := by
  refine ⟨hS,?_,hp,hc,hi,?_,?_,?_,S.irrational,?_,?_⟩
  · rintro p ⟨w,hw,rfl⟩
    exact hU w (hS hw)
  · intro ω
    exact C.section_circle_embedding (S.data ω) hρ (C.family_circle_mem S hS ω)
  · intro ω u
    exact C.section_param_analytic (S.data ω) (C.family_circle_mem S hS ω) u
  · intro ω u
    exact C.section_param_deriv_ne (S.data ω) hρ (C.family_circle_mem S hS ω) u
  · intro ω w
    exact C.section_circle_conjugacy (S.data ω) hρ (C.family_circle_mem S hS ω) w
  · rintro p ⟨w,hw,rfl⟩
    exact (C.section_return_event (hS hw)).2

theorem uniform_neighborhood_families {α τ s : ℝ} {U : Set Plane}
    (D : ExtensionData K α τ) (hs : 0 < s) (hτ : τ ≠ 0)
    (hK : SmallRadialIntersection K) (hU : U ∈ 𝓝 m) :
    ∃ C' : NormalFormChartNeighborhood N z H I K, C'.domain ⊆ C.domain ∧
      ∃ A a q t0 : ℝ, 0 < A ∧ 0 < a ∧ 0 < q ∧ q ≤ 1 ∧
        0 < t0 ∧ t0 ≤ 1/2 ∧ a+16*q ≤ s ∧
        ∀ t : ℝ, 0 < t → t ≤ t0 →
          ∃ P : PerfectInvariantFamily D a q t A,
          ∃ S : InvariantLiftFamily (scaledPhysicalMap K (t^2)) (D.lift (t^2)) P.frequencies,
            S.lowerRadius=1/2 ∧ S.upperRadius=5/2 ∧ C'.FamilyGeometry S U := by
  obtain ⟨C',hsub,himage⟩ := C.exists_restrict_neighborhood hU
  obtain ⟨A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,hfamilies⟩ :=
    C'.uniform_section_positive_area_families D hs hτ hK
  refine ⟨C',hsub,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,?_⟩
  intro t ht htt0
  obtain ⟨P,S,hlo,hup,hcontain,harea,hcompact,hinvar⟩ := hfamilies t ht htt0
  exact ⟨P,S,hlo,hup,C'.familyGeometry_of_containment S (ne_of_gt (pow_pos ht 2))
    hcontain himage harea hcompact hinvar⟩

end ABCFlow.KAM.NormalFormChartNeighborhood

