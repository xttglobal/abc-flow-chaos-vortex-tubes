/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Suspension.Strip
import Mathlib.Dynamics.Ergodic.Action.Basic
import Mathlib.Dynamics.Ergodic.Ergodic
import Mathlib.MeasureTheory.Group.Measure

/-! A real-flow invariant representative for sets invariant almost everywhere
under each time map. This avoids taking a null-set trace on a return section. -/
set_option autoImplicit false
noncomputable section
open MeasureTheory Set Filter
namespace Foundations.Entropy.Suspension

variable {Y : Type*} [MetricSpace Y] [MeasurableSpace Y] [BorelSpace Y]

/-- Orbitwise full-time membership; defined using Lebesgue measure on all real time. -/
def invariantRepresentative (F : Flow ℝ Y) (A : Set Y) : Set Y :=
  {y | ∀ᵐ t : ℝ, F t y ∈ A}

theorem invariantRepresentative_measurable (F : Flow ℝ Y) (A : Set Y)
    (hA : MeasurableSet A) : MeasurableSet (invariantRepresentative F A) := by
  have hm : MeasurableSet {p : Y × ℝ | F p.2 p.1 ∉ A} :=
    (F.continuous continuous_snd continuous_fst).measurable hA.compl
  have h := measurable_measure_prodMk_left (ν := (volume : Measure ℝ)) hm
  have he : invariantRepresentative F A =
      {y | volume ((Prod.mk y) ⁻¹' {p : Y × ℝ | F p.2 p.1 ∉ A}) = 0} := by
    ext y
    exact ae_iff
  rw [he]
  exact measurableSet_eq_fun h measurable_const

theorem invariantRepresentative_invariant (F : Flow ℝ Y) (A : Set Y)
    (hA : MeasurableSet A) (t : ℝ) :
    F t ⁻¹' invariantRepresentative F A = invariantRepresentative F A := by
  ext y
  change (∀ᵐ s : ℝ, F s (F t y) ∈ A) ↔ (∀ᵐ s : ℝ, F s y ∈ A)
  simp_rw [← Flow.map_add]
  have h := ae_map_iff (measurePreserving_add_right (volume : Measure ℝ) t).aemeasurable
    ((F.continuous continuous_id (continuous_const (y := y))).measurable hA)
  rw [(measurePreserving_add_right (volume : Measure ℝ) t).map_eq] at h
  exact h.symm

theorem invariantRepresentative_ae_eq (F : Flow ℝ Y) (σ : Measure Y) [SFinite σ]
    (A : Set Y) (hA : MeasurableSet A)
    (hInv : ∀ t : ℝ, F t ⁻¹' A =ᵐ[σ] A) :
    invariantRepresentative F A =ᵐ[σ] A := by
  have hm : MeasurableSet {p : ℝ × Y | F p.1 p.2 ∈ A ↔ p.2 ∈ A} :=
    ((F.continuous continuous_fst continuous_snd).measurable hA).iff (measurable_snd hA)
  have ht : ∀ᵐ t : ℝ, ∀ᵐ y ∂σ, F t y ∈ A ↔ y ∈ A :=
    ae_of_all _ (fun t => (hInv t).mono (fun y hy => Iff.of_eq hy))
  have hy := (Measure.ae_ae_comm hm).mp ht
  filter_upwards [hy] with y hy
  apply propext
  change (∀ᵐ t : ℝ, F t y ∈ A) ↔ y ∈ A
  simpa only [eventually_const] using Filter.eventually_congr hy

variable {X : Type*} [MetricSpace X] [CompactSpace X]
    [MeasurableSpace X] [BorelSpace X]

def flowOut (F : Flow ℝ Y) (i : C(X,Y)) : C(X × ℝ,Y) :=
  ⟨fun p => F p.2 (i p.1), F.continuous continuous_snd (i.continuous.comp continuous_fst)⟩

def suspendedMeasure (F : Flow ℝ Y) (i : C(X,Y)) (μ : Measure X) (τ : C(X,ℝ)) : Measure Y :=
  (normalizedStrip μ τ).map (flowOut F i)

omit [CompactSpace X] in
theorem ae_mem_suspendedMeasure_of_base (F : Flow ℝ Y) (i : C(X,Y))
    (μ : Measure X) (τ : C(X,ℝ)) (A : Set Y) (hA : MeasurableSet A)
    (hInv : ∀ t : ℝ, F t ⁻¹' A = A) (hbase : ∀ᵐ x ∂μ, i x ∈ A) :
    ∀ᵐ y ∂suspendedMeasure F i μ τ, y ∈ A := by
  apply (ae_map_iff (flowOut F i).continuous.measurable.aemeasurable hA).mpr
  have hprod : ∀ᵐ p ∂μ.prod (volume : Measure ℝ), F p.2 (i p.1) ∈ A := by
    apply (Measure.ae_prod_iff_ae_ae ((flowOut F i).continuous.measurable hA)).mpr
    filter_upwards [hbase] with x hx
    exact ae_of_all _ (fun t => by
      have h : F t (i x) ∈ A ↔ i x ∈ A := Set.ext_iff.mp (hInv t) (i x)
      exact h.mpr hx)
  exact (Measure.ae_smul_measure_le _) (ae_restrict_of_ae hprod)

omit [CompactSpace X] in
/-- Exact invariant sets have the required null/conull law by tracing to the
section; this lemma is used only after the measurable invariant representative. -/
theorem suspendedMeasure_exact_invariant_const (F : Flow ℝ Y) (i : C(X,Y))
    (μ : Measure X) (τ : C(X,ℝ)) (P : X → X) (hP : PreErgodic P μ)
    (hreturn : ∀ x, F (τ x) (i x) = i (P x))
    (A : Set Y) (hA : MeasurableSet A) (hInv : ∀ t : ℝ, F t ⁻¹' A = A) :
    EventuallyConst A (ae (suspendedMeasure F i μ τ)) := by
  have hB : P ⁻¹' (i ⁻¹' A) = i ⁻¹' A := by
    ext x
    change i (P x) ∈ A ↔ i x ∈ A
    rw [← hreturn x]
    exact Set.ext_iff.mp (hInv (τ x)) (i x)
  rcases hP.ae_mem_or_ae_notMem (i.continuous.measurable hA) hB with h | h
  · exact eventuallyConst_set.mpr (Or.inl (ae_mem_suspendedMeasure_of_base F i μ τ A hA hInv h))
  · have hcompl : ∀ t : ℝ, F t ⁻¹' Aᶜ = Aᶜ := by
      intro t
      rw [preimage_compl,hInv t]
    exact eventuallyConst_set.mpr
      (Or.inr (ae_mem_suspendedMeasure_of_base F i μ τ Aᶜ hA.compl hcompl h))

theorem suspendedMeasure_probability (F : Flow ℝ Y) (i : C(X,Y))
    (μ : Measure X) [IsFiniteMeasure μ] (τ : C(X,ℝ))
    (hτ : ∀ x, 0 ≤ τ x) (hM : 0 < ∫ x, τ x ∂μ) :
    IsProbabilityMeasure (suspendedMeasure F i μ τ) := by
  letI := normalizedStrip_probability μ τ hτ hM
  exact Measure.isProbabilityMeasure_map (flowOut F i).continuous.measurable.aemeasurable

/-- This is the full per-time-a.e. invariant-set law for real-flow ergodicity,
not an assertion of ergodicity of any particular discrete-time map. -/
theorem suspendedMeasure_ae_invariant_const (F : Flow ℝ Y) (i : C(X,Y))
    (μ : Measure X) [IsFiniteMeasure μ] (τ : C(X,ℝ))
    (hτ : ∀ x, 0 ≤ τ x) (hM : 0 < ∫ x, τ x ∂μ)
    (P : X → X) (hP : PreErgodic P μ)
    (hreturn : ∀ x, F (τ x) (i x) = i (P x))
    (A : Set Y) (hA : MeasurableSet A)
    (hInv : ∀ t : ℝ, F t ⁻¹' A =ᵐ[suspendedMeasure F i μ τ] A) :
    EventuallyConst A (ae (suspendedMeasure F i μ τ)) := by
  letI := suspendedMeasure_probability F i μ τ hτ hM
  exact (suspendedMeasure_exact_invariant_const F i μ τ P hP hreturn
    (invariantRepresentative F A) (invariantRepresentative_measurable F A hA)
    (invariantRepresentative_invariant F A hA)).congr
      (invariantRepresentative_ae_eq F (suspendedMeasure F i μ τ) A hA hInv)

variable [CompactSpace Y]

theorem suspendedMeasure_preserving (F : Flow ℝ Y) (i : C(X,Y))
    (μ : Measure X) [IsFiniteMeasure μ] (τ : C(X,ℝ))
    (hτ : ∀ x, 0 ≤ τ x) (hM : 0 < ∫ x, τ x ∂μ)
    (P : X ≃ₜ X) (hP : MeasurePreserving P μ μ)
    (hreturn : ∀ x, F (τ x) (i x) = i (P x)) (t : ℝ) :
    MeasurePreserving (F t) (suspendedMeasure F i μ τ) (suspendedMeasure F i μ τ) := by
  obtain ⟨σ,hprob,hpres,htest⟩ := exists_invariant_occupation_probability F i τ μ hτ hM P hP hreturn
  letI := hprob
  have he := eq_normalizedStrip_map μ τ hτ hM (flowOut F i) σ htest
  change σ = suspendedMeasure F i μ τ at he
  rw [← he]
  exact hpres t

/-- Ergodicity of the whole real action for the literal normalized suspended
measure. The action instance is explicitly the given Flow's additive action. -/
theorem suspendedMeasure_ergodic (F : Flow ℝ Y) (i : C(X,Y))
    (μ : Measure X) [IsFiniteMeasure μ] (τ : C(X,ℝ))
    (hτ : ∀ x, 0 ≤ τ x) (hM : 0 < ∫ x, τ x ∂μ)
    (P : X ≃ₜ X) (hP : Ergodic P μ)
    (hreturn : ∀ x, F (τ x) (i x) = i (P x)) :
    letI : AddAction ℝ Y := F.toAddAction
    ErgodicVAdd ℝ Y (suspendedMeasure F i μ τ) := by
  letI : AddAction ℝ Y := F.toAddAction
  refine { measure_preimage_vadd := ?_, aeconst_of_forall_preimage_vadd_ae_eq := ?_ }
  · intro t A hA
    exact (suspendedMeasure_preserving F i μ τ hτ hM P hP.toMeasurePreserving hreturn t).measure_preimage
      hA.nullMeasurableSet
  · intro A hA hInv
    exact suspendedMeasure_ae_invariant_const F i μ τ hτ hM P hP.toPreErgodic hreturn A hA hInv

end Foundations.Entropy.Suspension
