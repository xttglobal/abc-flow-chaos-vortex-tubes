/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.InvariantLiftFilledDisc
import ABCFlow.KAMLocalizedFamilies

/-! The same localized torus family has entire compact invariant section
fillings inside the retained chart, local-map source, and first-return domain.
This constructs invariant filled sets, not a solid mapping-torus model. -/
set_option autoImplicit false
noncomputable section
open Set Filter MeasureTheory
open scoped Topology
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
def sectionFilledDisc (_C : NormalFormChartNeighborhood N z H I K)
    (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V) : Set Plane :=
  N.normalFormSectionChart z H '' L.physicalClosedDisc ρ

variable (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)

theorem sectionFilledDisc_compact (hρ : 0 < ρ) (hdom : L.physicalClosedDisc ρ ⊆ C.domain) :
    IsCompact (C.sectionFilledDisc L) :=
  (L.physical_closed_disc_compact hρ).image_of_continuousOn
    (fun w hw => (C.section_analytic w (hdom hw)).continuousAt.continuousWithinAt)

theorem core_mem_sectionFilledDisc (hρ : 0 < ρ) : m ∈ C.sectionFilledDisc L :=
  ⟨0,interior_subset (L.zero_mem_physical_closed_disc_interior hρ),C.section_zero⟩

theorem sectionFilledDisc_invariant (hdom : L.physicalClosedDisc ρ ⊆ C.domain)
    (hinv : K '' L.physicalClosedDisc ρ=L.physicalClosedDisc ρ) :
    N.returnMap '' C.sectionFilledDisc L=C.sectionFilledDisc L := by
  ext p
  constructor
  · rintro ⟨_,⟨w,hw,rfl⟩,rfl⟩
    exact ⟨K w,hinv ▸ (show K w ∈ K '' L.physicalClosedDisc ρ from ⟨w,hw,rfl⟩),
      (C.conjugacy w (hdom hw)).symm⟩
  · rintro ⟨w,hw,rfl⟩
    have hw' : w ∈ K '' L.physicalClosedDisc ρ := hinv.symm ▸ hw
    obtain ⟨v,hv,rfl⟩ := hw'
    exact ⟨N.normalFormSectionChart z H v,⟨v,hv,rfl⟩,C.conjugacy v (hdom hv)⟩

variable {Ω : Set ℝ} (S : InvariantLiftFamily (scaledPhysicalMap K ρ) F Ω)

structure FilledFamilyGeometry (R : LocalDiscReturnNeighborhood N)
    (e : OpenPartialHomeomorph ℂ ℂ) (hρ : ρ ≠ 0) (r : ℝ) : Prop where
  localized : C.LocalizedTorusFamily S R hρ r
  closure_source : ∀ η : Ω, (S.data η).physicalClosedDisc ρ ⊆ e.source
  closure_chart : ∀ η : Ω, (S.data η).physicalClosedDisc ρ ⊆ C.domain
  section_mem : ∀ η : Ω, C.sectionFilledDisc (S.data η) ⊆ R.domain ∩ trueCoreBox m r
  normal_form_invariant : ∀ η : Ω,
    K '' (S.data η).physicalClosedDisc ρ=(S.data η).physicalClosedDisc ρ
  section_invariant : ∀ η : Ω,
    N.returnMap '' C.sectionFilledDisc (S.data η)=C.sectionFilledDisc (S.data η)
  section_compact : ∀ η : Ω, IsCompact (C.sectionFilledDisc (S.data η))
  core_mem : ∀ η : Ω, m ∈ C.sectionFilledDisc (S.data η)

theorem uniform_filled_families (R : LocalDiscReturnNeighborhood N)
    (hm : m ∈ fluxBox c) (e : OpenPartialHomeomorph ℂ ℂ)
    (he : (e : ℂ → ℂ)=K) (he0 : (0 : ℂ) ∈ e.source) (hzero : K 0=0)
    {α τ s r : ℝ} (D : ExtensionData K α τ)
    (hs : 0 < s) (hτ : τ ≠ 0) (hK : SmallRadialIntersection K) (hr : 0 < r) :
    ∃ C' : NormalFormChartNeighborhood N z H I K, C'.domain ⊆ C.domain ∧
      ∃ A a q t0 : ℝ, 0 < A ∧ 0 < a ∧ 0 < q ∧ q ≤ 1 ∧
        0 < t0 ∧ t0 ≤ 1/2 ∧ a+16*q ≤ s ∧
        ∀ (t : ℝ) (ht : 0 < t), t ≤ t0 →
          ∃ P : PerfectInvariantFamily D a q t A,
          ∃ S' : InvariantLiftFamily (scaledPhysicalMap K (t^2)) (D.lift (t^2)) P.frequencies,
            S'.lowerRadius=1/2 ∧ S'.upperRadius=5/2 ∧
            C'.FilledFamilyGeometry S' R e (pow_pos ht 2).ne' r := by
  obtain ⟨C0,hsub0,himage⟩ := C.exists_restrict_neighborhood
    (inter_mem R.domain_nhds (Metric.ball_mem_nhds m hr))
  obtain ⟨C',hsub,A,a,q,u,hA,ha,hq,hq1,hu,hu2,hwidth,hfamilies⟩ :=
    C0.uniform_localized_analytic_tori R hm D hs hτ hK hr
  obtain ⟨δ,hδ,hball⟩ := Metric.mem_nhds_iff.mp
    (inter_mem (C'.isOpen.mem_nhds C'.zero_mem) (e.open_source.mem_nhds he0))
  refine ⟨C',hsub.trans hsub0,A,a,q,min u (δ/(1+5)),hA,ha,hq,hq1,
    lt_min hu (div_pos hδ (by norm_num)),(min_le_left _ _).trans hu2,hwidth,?_⟩
  intro t ht htt0
  have htu := htt0.trans (min_le_left _ _)
  obtain ⟨P,S',hlo,hup,G⟩ := hfamilies t ht htu
  have ht1 : t ≤ 1 := by linarith [htu.trans hu2]
  have hcap : 5*t^2 ≤ δ := power_cap_of_linear_cap (by norm_num) ht.le ht1
    (htt0.trans (min_le_right _ _)) 1
  have hcontain (η : P.frequencies) :
      (S'.data η).physicalClosedDisc (t^2) ⊆ C'.domain ∩ e.source := by
    intro w hw
    apply hball
    simp only [Metric.mem_ball,dist_zero_right]
    have hb := S'.physical_closed_disc_norm_le (pow_pos ht 2) η hw
    rw [hup] at hb
    linarith
  have hinv (η : P.frequencies) : K '' (S'.data η).physicalClosedDisc (t^2)=
      (S'.data η).physicalClosedDisc (t^2) :=
    (S'.data η).physical_closed_disc_invariant (pow_pos ht 2) e he hzero
      (fun _ hw => (hcontain η hw).2)
  refine ⟨P,S',hlo,hup,⟨G,(fun η _ hw => (hcontain η hw).2),
    (fun η _ hw => (hcontain η hw).1),?_,hinv,?_,?_,?_⟩⟩
  · intro η
    rintro p ⟨w,hw,rfl⟩
    have h := himage w (hsub (hcontain η hw).1)
    refine ⟨h.1,?_⟩
    rw [trueCoreBox_eq_closedBall m hr.le]
    exact Metric.ball_subset_closedBall h.2
  · intro η
    exact C'.sectionFilledDisc_invariant (S'.data η) (fun _ hw => (hcontain η hw).1) (hinv η)
  · intro η
    exact C'.sectionFilledDisc_compact (S'.data η) (pow_pos ht 2) (fun _ hw => (hcontain η hw).1)
  · intro η
    exact C'.core_mem_sectionFilledDisc (S'.data η) (pow_pos ht 2)

end ABCFlow.KAM.NormalFormChartNeighborhood
