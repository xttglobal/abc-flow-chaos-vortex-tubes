/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CertifiedConeBridge
import ABCFlow.ConeGraphTransform

/-! The actual return-derivative cocycle on the compact chart orbit system.

Joint continuity of the flow derivative and the certified transverse event
give continuity of all matrix entries. The recorded-box assumption is the
same derivative-enclosure predicate used by the conjugacy bridge.
Continuous invariant directions and uniform iterate estimates are conclusions.
This module does not prove the enclosure premise.
-/
set_option autoImplicit false
namespace ABCFlow

theorem SectionLegWindow.derivative_entry_continuous {e : Fin 9}
    (B : SectionLegWindow e) (i j : Fin 2) :
    Continuous fun u : HSet.square => B.mapDerivative u (HSet.coordinateDirection j) i := by
  let N := Geometry.rectangles (Geometry.source e)
  let U := fun u : HSet.square => flowDerivative (B.time u) (N.chart u)
    (SectionLegWindow.sourceDirection e j)
  let F := fun u : HSet.square => field (B.point u)
  have hU : Continuous U :=
    (flowDerivative_continuous.comp (B.time_continuous.prodMk
      (N.chart_continuous.comp continuous_subtype_val))).clm_apply continuous_const
  have hF : Continuous F := field_continuous.comp B.point_continuous
  have hz : ∀ u : HSet.square, F u 2 ≠ 0 := fun u =>
    ne_of_gt (B.window.speed_pos.trans_le (B.window.hitPoint_speed (B.input u)))
  have hc : Continuous fun u : HSet.square => U u - (U u 2 / F u 2) • F u :=
    hU.sub (((continuous_apply 2).comp hU).div ((continuous_apply 2).comp hF) hz |>.smul hF)
  have hh := (SectionLegWindow.targetRow e i).continuous.comp hc
  simpa only [B.mapDerivative_coordinate, eventPointDerivative_apply_flowDerivative,
    Function.comp_def, U, F, N, SectionLegWindow.point, SectionLegWindow.time,
    CrossingWindow.hitPoint, SectionLegWindow.input] using! hh

namespace CertifiedHyperbolicCocycle
open scoped BoundedContinuousFunction
open ConeGraphTransform

abbrev Base := ChartSymbolicSystem.Orbit certifiedLegData
noncomputable def baseMap : Base ≃ₜ Base :=
  ClosedOrbits.shift (ChartSymbolicSystem.relation certifiedLegData)

def edgeFromVertices (i j : Fin 8) : Fin 9 :=
  if i = 0 ∧ j = 0 then 0 else i.succ

theorem edgeFromVertices_eq (e : Fin 9) :
    edgeFromVertices (Geometry.source e) (Geometry.target e) = e := by
  fin_cases e <;> decide

def edge (x : Base) : Fin 9 := edgeFromVertices (x.val 0).1 (x.val 1).1

theorem edge_continuous : Continuous edge := by
  have hh : Continuous fun p : Fin 8 × Fin 8 => edgeFromVertices p.1 p.2 :=
    continuous_of_discreteTopology
  have h0 : Continuous fun x : Base => (x.val 0).1 :=
    continuous_fst.comp ((continuous_apply (0 : ℤ)).comp continuous_subtype_val)
  have h1 : Continuous fun x : Base => (x.val 1).1 :=
    continuous_fst.comp ((continuous_apply (1 : ℤ)).comp continuous_subtype_val)
  exact hh.comp (h0.prodMk h1)

theorem edge_properties (x : Base) :
    Geometry.source (edge x) = (x.val 0).1 ∧
    Geometry.target (edge x) = (x.val 1).1 ∧
    (legWindows (edge x)).map (x.val 0).2 = ((x.val 1).2 : ABCFlow.Plane) := by
  obtain ⟨e, hs, ht, hm⟩ := x.property 0
  change Geometry.source e = (x.val 0).1 at hs
  change Geometry.target e = (x.val 1).1 at ht
  have he : edge x = e := by
    change edgeFromVertices (x.val 0).1 (x.val 1).1 = e
    rw [← hs, ← ht]
    exact edgeFromVertices_eq e
  rw [he]
  exact ⟨hs, ht, hm⟩

noncomputable def entry (e : Fin 9) (u : HSet.square) (i j : Fin 2) : ℝ :=
  (legWindows e).mapDerivative u (HSet.coordinateDirection j) i

theorem entry_continuous (i j : Fin 2) :
    Continuous fun p : Fin 9 × HSet.square => entry p.1 p.2 i j := by
  apply continuous_prod_of_discrete_left.mpr
  exact fun e => (legWindows e).derivative_entry_continuous i j

noncomputable def matrix (x : Base) : Mat :=
  ⟨entry (edge x) (x.val 0).2 0 0, entry (edge x) (x.val 0).2 0 1,
   entry (edge x) (x.val 0).2 1 0, entry (edge x) (x.val 0).2 1 1⟩

theorem matrix_entries_continuous :
    Continuous (fun x => (matrix x).a) ∧ Continuous (fun x => (matrix x).b) ∧
    Continuous (fun x => (matrix x).c) ∧ Continuous (fun x => (matrix x).d) := by
  have hp : Continuous fun x : Base => (edge x, (x.val 0).2) :=
    edge_continuous.prodMk (continuous_snd.comp ((continuous_apply (0 : ℤ)).comp continuous_subtype_val))
  exact ⟨(entry_continuous 0 0).comp hp, (entry_continuous 0 1).comp hp,
    (entry_continuous 1 0).comp hp, (entry_continuous 1 1).comp hp⟩

/-- The matrix acts as the actual derivative of the selected event map. -/
theorem matrix_act (x : Base) (v : ABCFlow.Plane) :
    act (matrix x) v = (legWindows (edge x)).mapDerivative (x.val 0).2 v := by
  ext i
  have hh := plane_linear_apply_eq_sum
    ((ContinuousLinearMap.proj i).comp ((legWindows (edge x)).mapDerivative (x.val 0).2)) v
  simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.proj_apply] at hh
  rw [hh]
  fin_cases i <;>
    simp [act, matrix, entry, Fin.sum_univ_two]

theorem matrix_bounds (h : CertifiedConeDerivativeBounds) (x : Base) : Bounds (matrix x) := by
  have hh := h (edge x) (x.val 0).2 (x.val 0).2.property
  exact Box.sound (Box.recorded_check (edge x)) (matrix x) hh.1 hh.2.1 hh.2.2.1 hh.2.2.2

theorem matrix_det_pos (h : CertifiedConeDerivativeBounds) (x : Base) :
    (1 / 3 : ℝ) < determinant (matrix x) := by
  have hh := h (edge x) (x.val 0).2 (x.val 0).2.property
  exact ConeHullCertificate.recorded_det_gt (edge x) hh.1 hh.2.1 hh.2.2.1 hh.2.2.2

/-- Conditional only on the actual derivative enclosures: continuous
directions, a unique splitting of every chart tangent vector, and uniform
rates for the true derivative cocycle over every finite forward itinerary. -/
theorem exists_uniform_directions (h : CertifiedConeDerivativeBounds) :
    ∃ u s : Base →ᵇ UnitInterval, ∀ x : Base,
      slope (matrix x) (u x) = u (baseMap x) ∧
      slope (stableMatrix (matrix x)) (s (baseMap x)) = s x ∧
      |((u x : UnitInterval) : ℝ)| ≤ 1 / 6 ∧
      (∀ v : ABCFlow.Plane, ∃ a b : ℝ,
        v = a • unstableVector (u x) + b • stableVector (s x)) ∧
      (∀ (r : ℝ) (n : ℕ),
        ‖iterateAct baseMap matrix n x (r • stableVector (s x))‖ ≤
          (1 / 2 : ℝ) ^ n * ‖r • stableVector (s x)‖) ∧
      (∀ (r : ℝ) (n : ℕ),
        (3 : ℝ) ^ n * ‖r • unstableVector (u x)‖ ≤
          ‖iterateAct baseMap matrix n x (r • unstableVector (u x))‖) := by
  obtain ⟨ha, hb, hc, hd⟩ := matrix_entries_continuous
  obtain ⟨u, s, hh⟩ := exists_invariant_slopes baseMap matrix (matrix_bounds h) ha hb hc hd
  refine ⟨u, s, fun x => ⟨(hh x).1, (hh x).2.1, (hh x).2.2, ?_, ?_, ?_⟩⟩
  · exact (splitting (u x) (s x) (hh x).2.2 (unit_abs (s x))).2
  · intro r n
    exact (stable_iterates baseMap matrix (matrix_bounds h) (fun x => (s x : ℝ))
      (fun x => unit_abs (s x)) (fun x => (hh x).2.1) x r n).2
  · intro r n
    exact (unstable_iterates baseMap matrix (matrix_bounds h) (fun x => (u x : ℝ))
      (fun x => unit_abs (u x)) (fun x => (hh x).1) x r n).2

end CertifiedHyperbolicCocycle
end ABCFlow
