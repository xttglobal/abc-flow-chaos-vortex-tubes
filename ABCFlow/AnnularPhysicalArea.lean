/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularPhysicalCircles
import ABCFlow.AnnularPositiveArea
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar

/-! Exact physical union and planar area under the original dilation.
No new circle choices or enlargement by closure are introduced. -/
set_option autoImplicit false
noncomputable section
open Set MeasureTheory
open scoped Pointwise

namespace ABCFlow.Annular

theorem volume_dilate {ρ : ℝ} (hρ : 0 ≤ ρ) (U : Set ℂ) :
    volume ((fun z : ℂ => ρ • z) '' U)=ENNReal.ofReal (ρ^2)*volume U := by
  rw [Set.image_smul]
  simpa only [Complex.finrank_real_complex] using
    Measure.addHaar_smul_of_nonneg (volume : Measure ℂ) hρ U

end ABCFlow.Annular

namespace ABCFlow.Moser.InvariantLiftFamily
open Annular
variable {K : ℂ → ℂ} {F : (ℂ × ℂ) → ℂ × ℂ} {Ω : Set ℝ}
variable (S : InvariantLiftFamily K F Ω)

def physicalUnion (ρ : ℝ) : Set ℂ := (fun z : ℂ => ρ • z) '' S.planarUnion

theorem physical_union_eq (ρ : ℝ) :
    S.physicalUnion ρ=⋃ ω : Ω, range ((S.data ω).physicalCircle ρ) := by
  ext z
  constructor
  · rintro ⟨v,hv,rfl⟩
    obtain ⟨ω,hw⟩ := mem_iUnion.mp hv
    obtain ⟨w,rfl⟩ := hw
    exact mem_iUnion.mpr ⟨ω,w,rfl⟩
  · intro hz
    obtain ⟨ω,hw⟩ := mem_iUnion.mp hz
    obtain ⟨w,rfl⟩ := hw
    exact ⟨(S.data ω).invariantCircle w,mem_iUnion.mpr ⟨ω,w,rfl⟩,rfl⟩

theorem physical_union_compact (ρ : ℝ) : IsCompact (S.physicalUnion ρ) := by
  apply S.planar_union_compact.image
  exact (continuous_const : Continuous (fun _ : ℂ => ρ)).smul continuous_id

theorem physical_union_volume {ρ : ℝ} (hρ : 0 ≤ ρ) :
    volume (S.physicalUnion ρ)=ENNReal.ofReal (ρ^2)*volume S.planarUnion :=
  volume_dilate hρ S.planarUnion

theorem physical_union_label_volume {ρ : ℝ} (hρ : 0 ≤ ρ) :
    volume (S.physicalUnion ρ)=ENNReal.ofReal (ρ^2)*volume (range S.areaLabel) := by
  rw [S.physical_union_volume hρ,S.planar_union_volume]

theorem physical_union_positive_volume {ρ : ℝ} (hρ : 0 < ρ)
    (harea : 0 < volume S.planarUnion) : 0 < volume (S.physicalUnion ρ) := by
  rw [S.physical_union_volume hρ.le]
  exact ENNReal.mul_pos (ne_of_gt (ENNReal.ofReal_pos.mpr (pow_pos hρ 2))) (ne_of_gt harea)

theorem physical_union_annulus {ρ : ℝ} (hρ : 0 ≤ ρ) {z : ℂ}
    (hz : z ∈ S.physicalUnion ρ) :
    ρ*S.lowerRadius ≤ ‖z‖ ∧ ‖z‖ ≤ ρ*S.upperRadius := by
  rw [S.physical_union_eq] at hz
  obtain ⟨ω,hw⟩ := mem_iUnion.mp hz
  obtain ⟨w,rfl⟩ := hw
  have hh := (S.data ω).physical_circle_annulus hρ w
  exact ⟨(mul_le_mul_of_nonneg_left (S.lower ω) hρ).trans hh.1,
    hh.2.trans (mul_le_mul_of_nonneg_left (S.upper ω) hρ)⟩

theorem physical_union_scale_volume (t : ℝ) :
    volume (S.physicalUnion (t^2))=ENNReal.ofReal (t^4)*volume S.planarUnion := by
  rw [S.physical_union_volume (sq_nonneg t)]
  congr 2
  ring

variable {ρ : ℝ} (Sρ : InvariantLiftFamily (scaledPhysicalMap K ρ) F Ω)

theorem physical_union_invariant (hρ : ρ ≠ 0) :
    K '' Sρ.physicalUnion ρ=Sρ.physicalUnion ρ := by
  rw [Sρ.physical_union_eq,Set.image_iUnion]
  exact iUnion_congr (fun ω => (Sρ.data ω).physical_circle_range hρ)

end ABCFlow.Moser.InvariantLiftFamily

namespace ABCFlow.Annular
open Moser NormalForm ComplexRealTaylor

theorem ExtensionData.uniform_physical_positive_area_families {K : ℂ → ℂ} {α τ s : ℝ}
    (D : ExtensionData K α τ) (hs : 0 < s) (hτ : τ ≠ 0)
    (hK : SmallRadialIntersection K) :
    ∃ A a q t0 : ℝ, 0 < A ∧ 0 < a ∧ 0 < q ∧ q ≤ 1 ∧
      0 < t0 ∧ t0 ≤ 1/2 ∧ a+16*q ≤ s ∧
      ∀ t : ℝ, 0 < t → t ≤ t0 →
        ∃ P : PerfectInvariantFamily D a q t A,
        ∃ S : InvariantLiftFamily (scaledPhysicalMap K (t^2)) (D.lift (t^2)) P.frequencies,
          S.lowerRadius=1/2 ∧ S.upperRadius=5/2 ∧
          0 < volume (S.physicalUnion (t^2)) ∧ IsCompact (S.physicalUnion (t^2)) ∧
          K '' S.physicalUnion (t^2)=S.physicalUnion (t^2) ∧
          ∀ z ∈ S.physicalUnion (t^2), t^2/2 ≤ ‖z‖ ∧ ‖z‖ ≤ 5*t^2/2 := by
  obtain ⟨A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,hfamilies⟩ :=
    D.uniform_positive_area_families hs hτ hK
  refine ⟨A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,?_⟩
  intro t ht htt0
  obtain ⟨P,S,hlo,hup,harea⟩ := hfamilies t ht htt0
  refine ⟨P,S,hlo,hup,S.physical_union_positive_volume (pow_pos ht 2) harea,
    S.physical_union_compact (t^2),S.physical_union_invariant (ne_of_gt (pow_pos ht 2)),?_⟩
  intro z hz
  have hb := S.physical_union_annulus (sq_nonneg t) hz
  rw [hlo,hup] at hb
  constructor <;> linarith [hb.1,hb.2]

theorem actual_uniform_physical_positive_area_families {K : ℂ → ℂ} {α τ s : ℝ}
    (ha : AnalyticAt ℝ K 0) (h0 : K 0=0)
    (h1 : ∀ w, fderiv ℝ K 0 w=polarPlus (α : ℂ)*w)
    (h2 : ∀ w, term K 0 2 w=0)
    (h3 : ∀ w, term K 0 3 w=Complex.I*polarPlus (α : ℂ)*(τ : ℂ)*w^2*star w)
    (hs : 0 < s) (hτ : τ ≠ 0) (hK : SmallRadialIntersection K) :
    ∃ D : ExtensionData K α τ, ∃ A a q t0 : ℝ,
      0 < A ∧ 0 < a ∧ 0 < q ∧ q ≤ 1 ∧ 0 < t0 ∧ t0 ≤ 1/2 ∧ a+16*q ≤ s ∧
      ∀ t : ℝ, 0 < t → t ≤ t0 →
        ∃ P : PerfectInvariantFamily D a q t A,
        ∃ S : InvariantLiftFamily (scaledPhysicalMap K (t^2)) (D.lift (t^2)) P.frequencies,
          S.lowerRadius=1/2 ∧ S.upperRadius=5/2 ∧
          0 < volume (S.physicalUnion (t^2)) ∧ IsCompact (S.physicalUnion (t^2)) ∧
          K '' S.physicalUnion (t^2)=S.physicalUnion (t^2) ∧
          ∀ z ∈ S.physicalUnion (t^2), t^2/2 ≤ ‖z‖ ∧ ‖z‖ ≤ 5*t^2/2 := by
  obtain ⟨D⟩ := exists_extension_data ha h0 h1 h2 h3
  exact ⟨D,D.uniform_physical_positive_area_families hs hτ hK⟩

end ABCFlow.Annular

