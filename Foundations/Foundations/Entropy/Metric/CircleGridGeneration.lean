/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.CircleGrid
import Mathlib.MeasureTheory.Constructions.BorelSpace.Metrizable

/-! The actual finite circle grids generate the original circle measurable
space. The source measurable structure in the criterion is arbitrary. -/
noncomputable section
open MeasureTheory Filter Set
open scoped Topology
namespace Foundations.Entropy.CircleGrid
variable (δ : ℝ) [Fact (0 < δ)]

theorem tendsto_grid_phase (u : AddCircle δ) :
    Tendsto (fun n : ℕ => δ * (quantize δ (n+1) (Nat.succ_pos n) u).val / (n+1))
      atTop (𝓝 (phase δ u)) := by
  have hlim : Tendsto (fun n : ℕ => δ / (n+1 : ℝ)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_atTop_mono
      (fun n : ℕ => (by linarith : (n : ℝ) ≤ (n : ℝ)+1)) tendsto_natCast_atTop_atTop)
  have herr : Tendsto (fun n : ℕ => phase δ u -
      δ * (quantize δ (n+1) (Nat.succ_pos n) u).val / (n+1)) atTop (𝓝 0) := by
    refine squeeze_zero (fun n => ?_) (fun n => ?_) hlim
    · simpa only [Nat.cast_add,Nat.cast_one] using (phase_error δ (n+1) (Nat.succ_pos n) u).1
    · simpa only [Nat.cast_add,Nat.cast_one] using (phase_error δ (n+1) (Nat.succ_pos n) u).2.le
  have h : Tendsto (fun n : ℕ => phase δ u - (phase δ u -
      δ * (quantize δ (n+1) (Nat.succ_pos n) u).val / (n+1))) atTop (𝓝 (phase δ u-0)) :=
    tendsto_const_nhds.sub herr
  simpa only [sub_sub_cancel,sub_zero] using h

/-- Measurability of all finite grid labels implies original circle measurability.
The original circle structure remains the codomain throughout. -/
theorem measurable_of_grid_comps {X : Type*} [MeasurableSpace X] (f : X → AddCircle δ)
    (hf : ∀ (Q : ℕ) (hQ : 0 < Q), Measurable (quantize δ Q hQ ∘ f)) : Measurable f := by
  have hp : Measurable (phase δ ∘ f) := by
    apply measurable_of_tendsto_metrizable
      (f := fun n x => δ * (quantize δ (n+1) (Nat.succ_pos n) (f x)).val / (n+1))
    · intro n
      exact (measurable_of_finite (fun j : Fin (n+1) => δ*j.val/(n+1 : ℝ))).comp
        (hf (n+1) (Nat.succ_pos n))
    · exact tendsto_pi_nhds.mpr (fun x => tendsto_grid_phase δ (f x))
  have h : Measurable (fun x => ((phase δ (f x) : ℝ) : AddCircle δ)) := AddCircle.measurable_mk'.comp hp
  simpa only [Function.comp_def,coe_phase] using h

def gridGenerators : Set (Set (AddCircle δ)) :=
  {s | ∃ (Q : ℕ) (hQ : 0 < Q) (A : Set (Fin Q)), s = (quantize δ Q hQ) ⁻¹' A}

/-- No countability hypothesis on an eventual base space enters this generation result. -/
theorem generateFrom_gridGenerators :
    MeasurableSpace.generateFrom (gridGenerators δ) = (inferInstance : MeasurableSpace (AddCircle δ)) := by
  apply le_antisymm
  · apply MeasurableSpace.generateFrom_le
    rintro s ⟨Q,hQ,A,rfl⟩
    exact (measurable_quantize δ Q hQ) (MeasurableSet.of_discrete)
  · let σ := MeasurableSpace.generateFrom (gridGenerators δ)
    have hq (Q : ℕ) (hQ : 0 < Q) :
        @Measurable (AddCircle δ) (Fin Q) σ inferInstance (quantize δ Q hQ ∘ id) := by
      intro A _hA
      exact MeasurableSpace.measurableSet_generateFrom ⟨Q,hQ,A,rfl⟩
    have hi : @Measurable (AddCircle δ) (AddCircle δ) σ
        (QuotientAddGroup.measurableSpace (AddSubgroup.zmultiples δ)) id :=
      @measurable_of_grid_comps δ _ (AddCircle δ) σ id hq
    intro s hs
    exact hi hs

end Foundations.Entropy.CircleGrid
