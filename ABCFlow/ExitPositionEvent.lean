/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScalarPositionGeometry
import ABCFlow.LocalEventAcceleration
import ABCFlow.RectangleTiltedCoordinates

/-! Bind a refined position remainder and local acceleration enclosures to
the original section map, retaining its exact source point and hit time. -/
set_option autoImplicit false
namespace ABCFlow.ExitPositionEvent
open Set QuadraticDoubleton QuadraticStepCertificate ScalarPositionStep

def coordinateBox (D : QuadraticDoubleton) (P : Fin 2 → RationalInterval) : JetChecker.Box :=
  fun i =>
    let a : RationalVector := fun j => if j=i then 1 else 0
    (polynomialRowBox D P a).add (frameRowBox a D.remainderFrame D.remainderBox)

theorem coordinateBox_mem {D : QuadraticDoubleton} {P : Fin 2 → RationalInterval}
    {ξ : Fin 2 → ℝ} {x : Space} (hx : D.MemAt ξ x) (hξ : ∀ j, ξ j ∈ P j) :
    ∀ i, x i ∈ coordinateBox D P i := by
  intro i
  let a : RationalVector := fun j => if j=i then 1 else 0
  let r : RationalVector := fun k => rowValue a (D.remainderFrame k)
  have hh := carries_row_mem (carries_initial hx r) hξ a rfl
  have he : rowBox r D.remainderBox = frameRowBox a D.remainderFrame D.remainderBox := by
    unfold rowBox frameRowBox
    apply congrArg (RationalInterval.sum Finset.univ)
    funext k
    simp [RationalInterval.mul,RationalInterval.point,mul_comm,r]
  rw [he] at hh
  simpa [a,rationalRow_apply,apply_ite,coordinateBox] using hh

def timeOffsets (d : ℚ) : RationalInterval := (RationalInterval.point 0).pad d

def corrected (C J A : RationalInterval) (d : ℚ) : RationalInterval :=
  C.add ((J.add (A.mul (timeOffsets d))).mul (timeOffsets d))

theorem event_mem {e : Fin 9} (B : SectionLegWindow e) (u : HSet.square)
    (i : Fin 2) (a : ℚ) (s : ℝ)
    {D : QuadraticDoubleton} {P : Fin 2 → RationalInterval} {ξ : Fin 2 → ℝ}
    {r : RationalVector} {I C J A : RationalInterval} {d error speed : ℚ}
    {W S0 C0 S1 C1 : JetChecker.Box}
    (hx : Carries D r I ξ (coverFlow s ((Geometry.rectangles (Geometry.source e)).chart u)))
    (hξ : ∀ j, ξ j ∈ P j)
    (hr : r = fun k => rowValue (RectangleSources.tiltedCoordinateRow (Geometry.target e) i a)
      (D.remainderFrame k))
    (hC : (((polynomialRowBox D P (RectangleSources.tiltedCoordinateRow
      (Geometry.target e) i a)).add I).add
        (RectangleSources.tiltedConstantBox (Geometry.target e) i B.offset a)).Included C)
    (hW : ∀ k, (coordinateBox D P k).Included (W k))
    (hS0 : ∀ k, ∀ z ∈ W k, Real.sin z ∈ S0 k)
    (hC0 : ∀ k, ∀ z ∈ W k, Real.cos z ∈ C0 k)
    (hS1 : ∀ k, ∀ z ∈ (W k).pad (2*d), Real.sin z ∈ S1 k)
    (hC1 : ∀ k, ∀ z ∈ (W k).pad (2*d), Real.cos z ∈ C1 k)
    (hJ : (rowBox (RectangleSources.tiltedCoordinateRow (Geometry.target e) i a)
      (LocalEventAcceleration.fieldBox S0 C0)).Included J)
    (hA : (rowBox (RectangleSources.tiltedCoordinateRow (Geometry.target e) i a)
      (LocalEventAcceleration.accelerationBox S1 C1)).Included A)
    (herr : TrigInterval.magnitude ((W 2).add ((sectionLevelBox (B.offset 2)).neg)) ≤ error)
    (hs : s ∈ Icc B.window.left B.window.right)
    (hspeed : 0 < speed) (hspeed_le : (speed:ℝ) ≤ B.window.speed)
    (hd : 0 ≤ d) (htime : error/speed ≤ d) :
    B.rawMap u i ∈ corrected C J A d := by
  let x := (Geometry.rectangles (Geometry.source e)).chart u
  let L := SectionLegWindow.tiltedRow e i (a:ℝ)
  have hworld : ∀ k, coverFlow s x k ∈ W k := fun k =>
    RationalInterval.mem_of_included (hW k) (coordinateBox_mem (carries_memAt hx) hξ k)
  have hnominal := RectangleSources.tiltedCoordinate_mem (Geometry.target e) i B.offset a
    (carries_row_mem hx hξ _ hr)
  rw [← B.level_eq] at hnominal
  have hnominal' := RationalInterval.mem_of_included hC hnominal
  have hheight : |coverFlow s x 2-B.window.level| ≤ (error:ℝ) := by
    have hh := TrigInterval.abs_le_magnitude (RationalInterval.add_mem (hworld 2)
      (RationalInterval.neg_mem (sectionLevel_mem (B.offset 2))))
    rw [← B.level_eq] at hh
    have hb : (TrigInterval.magnitude ((W 2).add ((sectionLevelBox (B.offset 2)).neg)):ℝ) ≤
        (error:ℝ) := Rat.cast_le.mpr herr
    simpa only [sub_eq_add_neg] using hh.trans hb
  have hdelta := B.time_sub_mem u hs hheight hspeed hspeed_le
  have hdelta' : |B.time u-s| ≤ (d:ℝ) := by
    have h0 := hdelta.1
    have h1 := hdelta.2
    change ((0-error/speed:ℚ):ℝ) ≤ _ at h0
    change _ ≤ ((0+error/speed:ℚ):ℝ) at h1
    have ht' : ((error/speed:ℚ):ℝ) ≤ (d:ℝ) := Rat.cast_le.mpr htime
    push_cast at h0 h1 ht'
    exact abs_le.mpr ⟨by linarith,by linarith⟩
  have hfield : L (field (coverFlow s x)) ∈ J := by
    rw [show L = rationalRow (RectangleSources.tiltedCoordinateRow (Geometry.target e) i a) from by
      ext v; exact (RectangleSources.tiltedCoordinateRow_target e i a v).symm]
    exact RationalInterval.mem_of_included hJ (rowBox_mem _
      (LocalEventAcceleration.field_mem (fun k => hS0 k _ (hworld k))
        (fun k => hC0 k _ (hworld k))))
  have hacc : ∀ t ∈ Icc (s-(d:ℝ)) (s+(d:ℝ)),
      L (jacobian (coverFlow t x) (field (coverFlow t x))) ∈ A := by
    intro t ht
    have ht' : |t-s| ≤ (d:ℝ) := abs_le.mpr ⟨by linarith [ht.1],by linarith [ht.2]⟩
    have htube := LocalEventAcceleration.local_position_mem hworld ht'
    rw [show L = rationalRow (RectangleSources.tiltedCoordinateRow (Geometry.target e) i a) from by
      ext v; exact (RectangleSources.tiltedCoordinateRow_target e i a v).symm]
    exact RationalInterval.mem_of_included hA (rowBox_mem _
      (LocalEventAcceleration.acceleration_mem (fun k => hS1 k _ (htube k))
        (fun k => hC1 k _ (htube k))))
  exact LocalEventAcceleration.rawMap_mem_of_local_field B u i a s hd hnominal'
    (fun t ht => LocalEventAcceleration.local_field_row_mem L x s hd hfield hacc ht) hdelta'

end ABCFlow.ExitPositionEvent
