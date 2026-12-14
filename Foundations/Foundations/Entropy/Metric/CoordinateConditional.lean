/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.ConditionalRelabeling

/-! The conditional entropy bound for paired coordinates of one finite name;
Walters, Chapter 4, chain and conditioning inequalities. -/
noncomputable section
open scoped BigOperators
open MeasureTheory
namespace Foundations.Entropy.Metric
variable {X J K : Type*} [MeasurableSpace X]
variable [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]
variable [Fintype K] [MeasurableSpace K] [DiscreteMeasurableSpace K]

theorem conditionalPartitionEntropy_le (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (η : X → K) (hξ : Measurable ξ) (hη : Measurable η) :
    conditionalPartitionEntropy μ ξ η hξ hη ≤ partitionEntropy μ ξ hξ := by
  have h := condEntropy_le (jointLaw μ ξ η hξ hη)
  rw [jointLaw_fst] at h
  exact h

/-- Every coordinate is retained by the head-tail split. -/
theorem headTail_injective (n : ℕ) : Function.Injective
    (fun w : Fin (n+1) → J => (w 0, fun i : Fin n => w i.succ)) := by
  intro a b h
  funext i
  refine Fin.cases ?_ (fun j => ?_) i
  · exact congrArg Prod.fst h
  · exact congrFun (congrArg Prod.snd h) j

/-- All coordinates and conditionings come from one actual joint observable. -/
theorem conditionalPartitionEntropy_coordinates_le (μ : Measure X)
    [IsProbabilityMeasure μ] (n : ℕ) (ξ : X → Fin n → J) (η : X → Fin n → K)
    (hξ : Measurable ξ) (hη : Measurable η) :
    conditionalPartitionEntropy μ ξ η hξ hη ≤
      ∑ i : Fin n, conditionalPartitionEntropy μ (fun x => ξ x i) (fun x => η x i)
        ((measurable_pi_apply i).comp hξ) ((measurable_pi_apply i).comp hη) := by
  induction n with
  | zero =>
      have h := (conditionalPartitionEntropy_le μ ξ η hξ hη).trans
        (partitionEntropy_le_log_card μ ξ hξ)
      simpa using h
  | succ n ih =>
      let a : X → J := fun x => ξ x 0
      let b : X → Fin n → J := fun x i => ξ x i.succ
      let c : X → K := fun x => η x 0
      let d : X → Fin n → K := fun x i => η x i.succ
      have ha : Measurable a := (measurable_pi_apply 0).comp hξ
      have hb : Measurable b := measurable_pi_lambda _
        (fun i => (measurable_pi_apply i.succ).comp hξ)
      have hc : Measurable c := (measurable_pi_apply 0).comp hη
      have hd : Measurable d := measurable_pi_lambda _
        (fun i => (measurable_pi_apply i.succ).comp hη)
      have he := conditionalPartitionEntropy_relabel_first μ ξ η hξ hη
        (fun w : Fin (n+1) → J => (w 0, fun i : Fin n => w i.succ))
        (headTail_injective n)
      have hj := conditionalPartitionEntropy_joint_le μ a b η ha hb hη
      have h1 := conditionalPartitionEntropy_map_conditioning_le μ a η ha hη
        (fun w : Fin (n+1) → K => w 0)
      have h2 := conditionalPartitionEntropy_map_conditioning_le μ b η hb hη
        (fun w : Fin (n+1) → K => fun i : Fin n => w i.succ)
      have hi := ih b d hb hd
      rw [Fin.sum_univ_succ]
      change conditionalPartitionEntropy μ ξ η hξ hη ≤
        conditionalPartitionEntropy μ a c ha hc +
        ∑ i : Fin n, conditionalPartitionEntropy μ (fun x => b x i) (fun x => d x i)
          ((measurable_pi_apply i).comp hb) ((measurable_pi_apply i).comp hd)
      calc
        _ = conditionalPartitionEntropy μ (fun x => (a x, b x)) η (ha.prodMk hb) hη := he.symm
        _ ≤ _ := hj
        _ ≤ conditionalPartitionEntropy μ a c ha hc + conditionalPartitionEntropy μ b d hb hd :=
          add_le_add h1 h2
        _ ≤ _ := add_le_add le_rfl hi

end Foundations.Entropy.Metric
