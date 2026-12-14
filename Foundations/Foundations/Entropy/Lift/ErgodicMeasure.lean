/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Lift.InvariantMeasure
import Mathlib.Dynamics.Ergodic.Extreme
import Mathlib.Analysis.Convex.KreinMilman
import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.PiProd

/-! Real integral coordinates for actual invariant probability measures and
an explicit bridge between real and ENNReal extremality. -/
set_option autoImplicit false
noncomputable section
open MeasureTheory Set
open scoped ENNReal Topology
namespace Foundations.Entropy.Lift

variable {X : Type*} [TopologicalSpace X] [MeasurableSpace X] [BorelSpace X]
    [CompactSpace X] [T2Space X] [HasOuterApproxClosed X]

def integralCoordinates (μ : ProbabilityMeasure X) : C(X, ℝ) → ℝ :=
  fun f => ∫ x, f x ∂(μ : Measure X)

theorem integralCoordinates_continuous : Continuous (integralCoordinates (X := X)) :=
  continuous_pi (fun f => ProbabilityMeasure.continuous_integral_continuousMap f)

theorem integralCoordinates_injective : Function.Injective (integralCoordinates (X := X)) := by
  intro μ ν h
  apply ProbabilityMeasure.toMeasure_injective
  have heq : (⟨(μ : Measure X), inferInstance⟩ : FiniteMeasure X) =
      ⟨(ν : Measure X), inferInstance⟩ := by
    apply FiniteMeasure.ext_of_forall_integral_eq
    intro f
    exact congrFun h f.toContinuousMap
  exact congrArg FiniteMeasure.toMeasure heq

def mixProbability (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a + b = 1)
    (μ ν : ProbabilityMeasure X) : ProbabilityMeasure X :=
  ⟨ENNReal.ofReal a • (μ : Measure X) + ENNReal.ofReal b • (ν : Measure X), by
    constructor
    simp only [Measure.add_apply, Measure.smul_apply, measure_univ, smul_eq_mul, mul_one]
    rw [← ENNReal.ofReal_add ha hb, hab, ENNReal.ofReal_one]⟩

theorem integralCoordinates_mix (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a + b = 1)
    (μ ν : ProbabilityMeasure X) :
    integralCoordinates (mixProbability a b ha hb hab μ ν) =
      a • integralCoordinates μ + b • integralCoordinates ν := by
  funext f
  change (∫ x, f x ∂(ENNReal.ofReal a • (μ : Measure X) + ENNReal.ofReal b • (ν : Measure X))) = _
  rw [integral_add_measure
    ((continuousTest_integrable (μ : Measure X) f).smul_measure ENNReal.ofReal_ne_top)
    ((continuousTest_integrable (ν : Measure X) f).smul_measure ENNReal.ofReal_ne_top),
    integral_smul_measure, integral_smul_measure, ENNReal.toReal_ofReal ha, ENNReal.toReal_ofReal hb]
  rfl

def invariantCoordinates (P : X → X) : Set (C(X, ℝ) → ℝ) :=
  integralCoordinates '' {μ : ProbabilityMeasure X | MeasurePreserving P (μ : Measure X) (μ : Measure X)}

theorem invariantCoordinates_compact (P : C(X, X)) : IsCompact (invariantCoordinates P) := by
  have hclosed : IsClosed {μ : ProbabilityMeasure X |
      MeasurePreserving P (μ : Measure X) (μ : Measure X)} := by
    have heq : {μ : ProbabilityMeasure X | MeasurePreserving P (μ : Measure X) (μ : Measure X)} =
        {μ | pushProbability P μ = μ} := by
      ext μ
      constructor
      · intro hp
        exact ProbabilityMeasure.toMeasure_injective hp.map_eq
      · intro hp
        exact ⟨P.continuous.measurable, congrArg ProbabilityMeasure.toMeasure hp⟩
    rw [heq]
    exact isClosed_eq (ProbabilityMeasure.continuous_map P.continuous) continuous_id
  exact hclosed.isCompact.image integralCoordinates_continuous

theorem ergodic_mem_extremeCoordinates (P : X → X) (μ : ProbabilityMeasure X)
    (hμ : Ergodic P (μ : Measure X)) :
    integralCoordinates μ ∈ extremePoints ℝ (invariantCoordinates P) := by
  refine ⟨⟨μ, hμ.toMeasurePreserving, rfl⟩, ?_⟩
  rintro _ ⟨μ1, hp1, rfl⟩ _ ⟨μ2, hp2, rfl⟩ ⟨a, b, ha, hb, hab, heq⟩
  have hmix : mixProbability a b ha.le hb.le hab μ1 μ2 = μ :=
    integralCoordinates_injective ((integralCoordinates_mix a b ha.le hb.le hab μ1 μ2).trans heq)
  have hsum : ENNReal.ofReal a + ENNReal.ofReal b = 1 := by
    rw [← ENNReal.ofReal_add ha.le hb.le, hab, ENNReal.ofReal_one]
  have hm : ENNReal.ofReal a • (μ1 : Measure X) + ENNReal.ofReal b • (μ2 : Measure X) =
      (μ : Measure X) := congrArg ProbabilityMeasure.toMeasure hmix
  have hleft : (μ1 : Measure X) = (μ : Measure X) :=
    hμ.mem_extremePoints.2 ⟨hp1, inferInstance⟩ ⟨hp2, inferInstance⟩
      ⟨ENNReal.ofReal a, ENNReal.ofReal b, ENNReal.ofReal_pos.mpr ha,
        ENNReal.ofReal_pos.mpr hb, hsum, hm⟩
  exact congrArg integralCoordinates (ProbabilityMeasure.toMeasure_injective hleft)

theorem ergodic_of_mem_extremeCoordinates (P : X → X) (μ : ProbabilityMeasure X)
    (hext : integralCoordinates μ ∈ extremePoints ℝ (invariantCoordinates P)) :
    Ergodic P (μ : Measure X) := by
  obtain ⟨μ0, hp0, heq0⟩ := hext.1
  have hpres : MeasurePreserving P (μ : Measure X) (μ : Measure X) := by
    have he := integralCoordinates_injective heq0
    simpa only [he, Set.mem_setOf_eq] using hp0
  apply Ergodic.of_mem_extremePoints
  refine ⟨⟨hpres, inferInstance⟩, ?_⟩
  rintro ν1 ⟨hp1, hprob1⟩ ν2 ⟨hp2, hprob2⟩ ⟨a, b, ha, hb, hab, heq⟩
  let μ1 : ProbabilityMeasure X := ⟨ν1, hprob1⟩
  let μ2 : ProbabilityMeasure X := ⟨ν2, hprob2⟩
  have hfinite : a ≠ ∞ ∧ b ≠ ∞ := ENNReal.add_ne_top.mp (by rw [hab]; exact ENNReal.one_ne_top)
  have har : 0 < a.toReal := ENNReal.toReal_pos ha.ne' hfinite.1
  have hbr : 0 < b.toReal := ENNReal.toReal_pos hb.ne' hfinite.2
  have hsum : a.toReal + b.toReal = 1 := by
    rw [← ENNReal.toReal_add hfinite.1 hfinite.2, hab, ENNReal.toReal_one]
  have hmix : mixProbability a.toReal b.toReal har.le hbr.le hsum μ1 μ2 = μ := by
    apply ProbabilityMeasure.toMeasure_injective
    change ENNReal.ofReal a.toReal • ν1 + ENNReal.ofReal b.toReal • ν2 = (μ : Measure X)
    rwa [ENNReal.ofReal_toReal hfinite.1, ENNReal.ofReal_toReal hfinite.2]
  have hsegment : integralCoordinates μ ∈
      openSegment ℝ (integralCoordinates μ1) (integralCoordinates μ2) := by
    refine ⟨a.toReal, b.toReal, har, hbr, hsum, ?_⟩
    rw [← integralCoordinates_mix a.toReal b.toReal har.le hbr.le hsum μ1 μ2, hmix]
  have hleft := hext.2 ⟨μ1, hp1, rfl⟩ ⟨μ2, hp2, rfl⟩ hsegment
  exact congrArg ProbabilityMeasure.toMeasure (integralCoordinates_injective hleft)


variable {Y : Type*} [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y]
    [CompactSpace Y] [T2Space Y] [HasOuterApproxClosed Y]

/-- Pullback of continuous tests is pushforward on real integral coordinates. -/
def coordinatePushforward (h : C(X, Y)) :
    (C(X, ℝ) → ℝ) →L[ℝ] (C(Y, ℝ) → ℝ) :=
  ContinuousLinearMap.pi (fun g => ContinuousLinearMap.proj (g.comp h))

theorem coordinatePushforward_integralCoordinates (h : C(X, Y))
    (μ : ProbabilityMeasure X) :
    coordinatePushforward h (integralCoordinates μ) =
      integralCoordinates (μ.map h.continuous.measurable.aemeasurable) := by
  funext g
  exact (integral_map h.continuous.measurable.aemeasurable
    g.continuous.aestronglyMeasurable).symm

/-- An ergodic probability on a continuous factor of a compact space has
an actual ergodic probability lift. The target dynamics need only be measurable. -/
theorem exists_ergodic_probability_lift
    (P : C(X, X)) (Q : Y → Y) (h : C(X, Y)) (hs : Function.Surjective h)
    (ν : Measure Y) [IsProbabilityMeasure ν]
    (hQ : Ergodic Q ν) (hsemi : Function.Semiconj h P Q) :
    ∃ μ : Measure X, IsProbabilityMeasure μ ∧ Ergodic P μ ∧ μ.map h = ν := by
  let νp : ProbabilityMeasure Y := ⟨ν, inferInstance⟩
  let F := (coordinatePushforward h).toContinuousAffineMap
  let K := invariantCoordinates (P : X → X)
  have hsubset : F '' K ⊆ invariantCoordinates Q := by
    rintro _ ⟨_, ⟨μ, hp, rfl⟩, rfl⟩
    refine ⟨μ.map h.continuous.measurable.aemeasurable, ?_, ?_⟩
    · exact (show MeasurePreserving h (μ : Measure X) ((μ : Measure X).map h) from
        ⟨h.continuous.measurable, rfl⟩).of_semiconj hp hsemi hQ.measurable
    · exact (coordinatePushforward_integralCoordinates h μ).symm
  have hmem : integralCoordinates νp ∈ F '' K := by
    obtain ⟨μ0, hprob, hp, hh⟩ := exists_invariant_probability_lift P Q h hs ν
      hQ.toMeasurePreserving hsemi
    let μp : ProbabilityMeasure X := ⟨μ0, hprob⟩
    refine ⟨integralCoordinates μp, ⟨μp, hp, rfl⟩, ?_⟩
    change coordinatePushforward h (integralCoordinates μp) = integralCoordinates νp
    rw [coordinatePushforward_integralCoordinates]
    exact congrArg integralCoordinates (ProbabilityMeasure.toMeasure_injective hh)
  have hext : integralCoordinates νp ∈ extremePoints ℝ (F '' K) :=
    inter_extremePoints_subset_extremePoints_of_subset hsubset
      ⟨hmem, ergodic_mem_extremeCoordinates Q νp hQ⟩
  obtain ⟨v, hv, hvν⟩ := surjOn_extremePoints_image F (invariantCoordinates_compact P) hext
  obtain ⟨μ, hp, rfl⟩ := hv.1
  have herg : Ergodic P (μ : Measure X) := ergodic_of_mem_extremeCoordinates P μ hv
  have hpush : (μ : Measure X).map h = ν := by
    have he : integralCoordinates (μ.map h.continuous.measurable.aemeasurable) =
        integralCoordinates νp := (coordinatePushforward_integralCoordinates h μ).symm.trans hvν
    exact congrArg ProbabilityMeasure.toMeasure (integralCoordinates_injective he)
  exact ⟨μ, inferInstance, herg, hpush⟩

end Foundations.Entropy.Lift
