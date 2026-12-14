/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EventMapDerivative
import ABCFlow.IntervalMeanValue

/-!
Whole-cell enclosures of the actual event-coordinate map, followed by a
finite rational check of the frozen covering inequalities. All source
points and both closed exit faces are covered by the grid argument.
-/

set_option autoImplicit false

namespace ABCFlow.EventImage

open Set

structure Certificate where
  centerValue : Fin 2 → RationalInterval
  derivative : Fin 2 → Fin 2 → RationalInterval
  image : Fin 2 → RationalInterval

def Certificate.Valid (c : Certificate) (n : Fin 2 → ℕ) : Prop :=
  ∀ i, (RationalInterval.meanValue (c.centerValue i) (c.derivative i)
    (SourceGrid.offsetBox n)).Included (c.image i)

instance (c : Certificate) (n : Fin 2 → ℕ) : Decidable (c.Valid n) := by
  unfold Certificate.Valid
  infer_instance

def Certificate.check (c : Certificate) (n : Fin 2 → ℕ) : Bool := decide (c.Valid n)

def Certificate.Encloses (c : Certificate) {e : Fin 9} (B : SectionLegWindow e)
    (n : Fin 2 → ℕ) (k : SourceGrid.Index n) : Prop :=
  (∀ i, B.map (fun j => (SourceGrid.parameterCenter n k j : ℝ)) i ∈ c.centerValue i) ∧
  ∀ u ∈ SourceGrid.cell n k, ∀ i j,
    B.mapDerivative u (HSet.coordinateDirection j) i ∈ c.derivative i j

theorem Certificate.sound (c : Certificate) {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j)
    (hc : c.check n = true) {e : Fin 9} (B : SectionLegWindow e) (k : SourceGrid.Index n)
    (hE : c.Encloses B n k) {v : Plane} (hv : v ∈ SourceGrid.cell n k) (i : Fin 2) :
    B.map v i ∈ c.image i := by
  have hvalid : c.Valid n := of_decide_eq_true hc
  apply RationalInterval.mem_of_included (hvalid i)
  refine RationalInterval.meanValue_mem (SourceGrid.cell_convex n k)
    (f := fun u : Plane => B.map u i)
    (f' := fun u => (ContinuousLinearMap.proj i).comp (B.mapDerivative u))
    (c := fun j => (SourceGrid.parameterCenter n k j : ℝ))
    (C := c.centerValue i) (J := c.derivative i) (V := SourceGrid.offsetBox n)
    ?_ (SourceGrid.center_mem_cell k) hv (hE.1 i) ?_ ?_
  · intro u hu
    have hd := (B.map_hasFDerivWithinAt ⟨u, SourceGrid.cell_subset_square hn k hu⟩).mono
      (SourceGrid.cell_subset_square hn k)
    exact (hasFDerivAt_apply i (B.map u)).comp_hasFDerivWithinAt u hd
  · intro u hu j
    exact hE.2 u hu i j
  · exact SourceGrid.offsets_mem hv

def signedImage (e : Fin 9) (c : Certificate) : RationalInterval :=
  (RationalInterval.point (Geometry.orientation e : ℚ)).mul (c.image 0)

def CoveringValid (e : Fin 9) (n : Fin 2 → ℕ) (c : SourceGrid.Index n → Certificate) : Prop :=
  ∀ k, (-1 < ((c k).image 1).lo ∧ ((c k).image 1).hi < 1) ∧
    ((k 0).val = 0 → (signedImage e (c k)).hi < -1) ∧
    ((k 0).val + 1 = n 0 → 1 < (signedImage e (c k)).lo)

instance (e : Fin 9) (n : Fin 2 → ℕ) (c : SourceGrid.Index n → Certificate) :
    Decidable (CoveringValid e n c) := by
  unfold CoveringValid
  infer_instance

def coveringCheck (e : Fin 9) (n : Fin 2 → ℕ) (c : SourceGrid.Index n → Certificate) : Bool :=
  decide (CoveringValid e n c)

theorem coveringBounds {e : Fin 9} (B : SectionLegWindow e)
    {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j) (c : SourceGrid.Index n → Certificate)
    (hcheck : ∀ k, (c k).check n = true) (hE : ∀ k, (c k).Encloses B n k)
    (hcover : coveringCheck e n c = true) : B.CoveringBounds := by
  have hvalid : CoveringValid e n c := of_decide_eq_true hcover
  have himage (u : HSet.square) (k : SourceGrid.Index n) (hu : (u : Plane) ∈ SourceGrid.cell n k)
      (i : Fin 2) : B.rawMap u i ∈ (c k).image i := by
    have h := (c k).sound hn (hcheck k) B k (hE k) hu i
    rwa [B.map_on_square] at h
  have hsigned (u : HSet.square) (k : SourceGrid.Index n)
      (hu : (u : Plane) ∈ SourceGrid.cell n k) :
      (Geometry.orientation e : ℝ) * B.rawMap u 0 ∈ signedImage e (c k) := by
    simpa only [signedImage, Rat.cast_intCast] using!
      RationalInterval.mul_mem (RationalInterval.mem_point (Geometry.orientation e : ℚ))
        (himage u k hu 0)
  constructor
  · intro u
    obtain ⟨k, hk⟩ := SourceGrid.exists_cell hn u.property
    have hh := himage u k hk 1
    have hl : (-1 : ℝ) < ((c k).image 1).lo := by exact_mod_cast (hvalid k).1.1
    have hr : (((c k).image 1).hi : ℝ) < 1 := by exact_mod_cast (hvalid k).1.2
    exact ⟨hl.trans_le hh.1, hh.2.trans_lt hr⟩
  · intro u
    obtain ⟨k, hk⟩ := SourceGrid.exists_cell hn u.property
    have hh := hsigned u k hk
    constructor
    · intro hu
      have hindex : (k 0).val = 0 :=
        SourceGrid.left_index_of_mem (hn 0) (hu ▸ hk 0)
      have hhi : ((signedImage e (c k)).hi : ℝ) < -1 := by
        exact_mod_cast (hvalid k).2.1 hindex
      exact hh.2.trans_lt hhi
    · intro hu
      have hindex : (k 0).val + 1 = n 0 :=
        SourceGrid.right_index_of_mem (hn 0) (hu ▸ hk 0)
      have hlo : (1 : ℝ) < (signedImage e (c k)).lo := by
        exact_mod_cast (hvalid k).2.2 hindex
      exact hlo.trans_le hh.1

end ABCFlow.EventImage

namespace ABCFlow

theorem fullShiftClaim_of_cell_certificates (B : ∀ e, SectionLegWindow e)
    (n : Fin 9 → Fin 2 → ℕ) (hn : ∀ e j, 0 < n e j)
    (c : ∀ e, SourceGrid.Index (n e) → EventImage.Certificate)
    (hcheck : ∀ e k, (c e k).check (n e) = true)
    (hE : ∀ e k, (c e k).Encloses (B e) (n e) k)
    (hcover : ∀ e, EventImage.coveringCheck e (n e) (c e) = true) : FullShiftClaim :=
  fullShiftClaim_of_event_windows B (fun e =>
    EventImage.coveringBounds (B e) (hn e) (c e) (hcheck e) (hE e) (hcover e))

end ABCFlow
