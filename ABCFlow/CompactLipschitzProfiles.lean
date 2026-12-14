/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.ContinuousMap.Bounded.ArzelaAscoli
import Mathlib.Topology.Instances.ENNReal.Lemmas

/-! Compactness of closed, uniformly Lipschitz continuous-map families with
values in a compact set, in the existing compact-source supremum topology. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal Topology BoundedContinuousFunction

namespace ABCFlow.ProfileCompactness

variable {X Y : Type*} [PseudoMetricSpace X] [CompactSpace X] [PseudoMetricSpace Y]

theorem compact_closed_lipschitz_family (s : Set Y) (hs : IsCompact s)
    (A : Set C(X,Y)) (hA : IsClosed A) (L : ℝ≥0)
    (hvalues : ∀ f∈A, ∀ x, f x∈s) (hLip : ∀ f∈A, LipschitzWith L f) : IsCompact A := by
  let e : C(X,Y) ≃ᵢ (X →ᵇ Y) := ContinuousMap.isometryEquivBoundedOfCompact X Y
  let B : Set (X →ᵇ Y) := e.symm ⁻¹' A
  have hB : IsClosed B := hA.preimage e.symm.continuous
  have hv : ∀ (f : X →ᵇ Y) (x : X), f∈B → f x∈s := by
    intro f x hf
    exact hvalues (e.symm f) hf x
  have heq : Equicontinuous ((↑) : B → X → Y) := by
    have hb : Continuous (fun t : ℝ => (L : ℝ)*t) := continuous_const.mul continuous_id
    apply Metric.equicontinuous_of_continuity_modulus (fun t : ℝ => (L : ℝ)*t)
      (by simpa only [mul_zero] using hb.tendsto (0 : ℝ))
    intro x y f
    exact (hLip (e.symm f.val) f.property).dist_le_mul x y
  have hc := BoundedContinuousFunction.arzela_ascoli₂ s hs B hB hv heq
  have himage : e.symm '' B=A := Set.image_preimage_eq A e.symm.surjective
  have hh := hc.image e.symm.continuous
  rwa [himage] at hh

theorem compact_lipschitz_range [T2Space Y] (s : Set Y) (hs : IsCompact s) (L : ℝ≥0) :
    IsCompact {f : C(X,Y) | (∀ x, f x∈s) ∧ LipschitzWith L f} := by
  have hv : IsClosed {f : C(X,Y) | ∀ x, f x∈s} := by
    simp only [Set.setOf_forall]
    exact isClosed_iInter (fun x => hs.isClosed.preimage (continuous_eval_const x))
  have hL : IsClosed {f : C(X,Y) | LipschitzWith L f} :=
    (isClosed_setOf_lipschitzWith L).preimage continuous_coeFun
  exact compact_closed_lipschitz_family s hs _ (hv.inter hL) L
    (fun _ hf => hf.1) (fun _ hf => hf.2)

end ABCFlow.ProfileCompactness

