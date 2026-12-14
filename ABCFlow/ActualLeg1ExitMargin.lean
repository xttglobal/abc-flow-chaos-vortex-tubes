/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ActualExitMargins
import ABCFlow.ExitScalarActualFaces

/-! The original literal exit overshoot on all nine original closed exit faces.
Ten leg-one right-face cells use the refined actual position proof; all other
cells use the accepted center and original derivative enclosures. -/
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 128000000
namespace ABCFlow.ActualLeg1ExitMargin
open Set EventImage ActualExitMargins

def left (b : Fin (N0Return.fine 1)) : RationalInterval :=
  (N0EventCovering1.leftCert b).data.result.centerValue 0
def right (b : Fin (N0Return.fine 1)) : RationalInterval :=
  (N0EventCovering1.rightCert b).data.result.centerValue 0

theorem left_valid : ∀ b, threshold ≤
    (outwardImage 1 N0Return.fine (faceIndex (firstIndex (N0Return.fine_pos 0)) b)
      (-1) (left b) Leg1ScalarData.hull).lo := by decide +kernel

theorem right_valid : ∀ b : Fin (N0Return.fine 1), 10 ≤ b.val → threshold ≤
    (outwardImage 1 N0Return.fine (faceIndex (lastIndex (N0Return.fine_pos 0)) b)
      1 (right b) Leg1ScalarData.hull).lo := by decide +kernel

theorem left_center (b : Fin (N0Return.fine 1)) :
    N0Return.legWindow1.map (fun j =>
      (SourceGrid.parameterCenter N0Return.fine (faceIndex (firstIndex (N0Return.fine_pos 0)) b) j : ℝ)) 0 ∈ left b :=
  ((N0EventCovering1.leftCert b).result_encloses N0Return.fine_pos
    (N0EventCovering1.left_check b) N0Return.legWindow1 _ (N0EventCovering1.leftCell b).encloses).1 0

theorem right_center (b : Fin (N0Return.fine 1)) :
    N0Return.legWindow1.map (fun j =>
      (SourceGrid.parameterCenter N0Return.fine (faceIndex (lastIndex (N0Return.fine_pos 0)) b) j : ℝ)) 0 ∈ right b :=
  ((N0EventCovering1.rightCert b).result_encloses N0Return.fine_pos
    (N0EventCovering1.right_check b) N0Return.legWindow1 _ (N0EventCovering1.rightCell b).encloses).1 0

theorem refined_right (b : Fin 10) (u : HSet.square) (hface : (u : Plane) 0 = 1)
    (ht : (u : Plane) 1 ∈ SourceGrid.interval 64 (b.castLE (by decide : 10 ≤ 64))) :
    (threshold : ℝ) ≤ N0Return.legWindow1.map u 0 := by
  change RationalInterval.Mem _ _ at ht
  simp only [threshold,Rat.cast_div,Rat.cast_ofNat]
  fin_cases b
  · apply ExitCornerScalar0.actual_bound u hface
    norm_num [RationalInterval.Mem,SourceGrid.interval,SourceGrid.center,SourceGrid.radius] at ht ⊢
    exact ht
  · apply ExitAdjacentScalar0.actual_bound u hface
    norm_num [RationalInterval.Mem,SourceGrid.interval,SourceGrid.center,SourceGrid.radius] at ht ⊢
    exact ht
  · apply ExitAdjacentScalar1.actual_bound u hface
    norm_num [RationalInterval.Mem,SourceGrid.interval,SourceGrid.center,SourceGrid.radius] at ht ⊢
    exact ht
  · apply ExitAdjacentScalar2.actual_bound u hface
    norm_num [RationalInterval.Mem,SourceGrid.interval,SourceGrid.center,SourceGrid.radius] at ht ⊢
    exact ht
  · apply ExitAdjacentScalar3.actual_bound u hface
    norm_num [RationalInterval.Mem,SourceGrid.interval,SourceGrid.center,SourceGrid.radius] at ht ⊢
    exact ht
  · apply ExitAdjacentScalar4.actual_bound u hface
    norm_num [RationalInterval.Mem,SourceGrid.interval,SourceGrid.center,SourceGrid.radius] at ht ⊢
    exact ht
  · apply ExitAdjacentScalar5.actual_bound u hface
    norm_num [RationalInterval.Mem,SourceGrid.interval,SourceGrid.center,SourceGrid.radius] at ht ⊢
    exact ht
  · apply ExitAdjacentScalar6.actual_bound u hface
    norm_num [RationalInterval.Mem,SourceGrid.interval,SourceGrid.center,SourceGrid.radius] at ht ⊢
    exact ht
  · apply ExitAdjacentScalar7.actual_bound u hface
    norm_num [RationalInterval.Mem,SourceGrid.interval,SourceGrid.center,SourceGrid.radius] at ht ⊢
    exact ht
  · apply ExitAdjacentScalar8.actual_bound u hface
    norm_num [RationalInterval.Mem,SourceGrid.interval,SourceGrid.center,SourceGrid.radius] at ht ⊢
    exact ht

theorem bound (u : HSet.square) :
    ((u : Plane) 0 = -1 → (Geometry.orientation 1 : ℝ) * N0Return.legWindow1.map u 0 ≤ -(threshold : ℝ)) ∧
    ((u : Plane) 0 = 1 → (threshold : ℝ) ≤ (Geometry.orientation 1 : ℝ) * N0Return.legWindow1.map u 0) := by
  constructor
  · intro hu
    obtain ⟨k,hk⟩ := SourceGrid.exists_cell N0Return.fine_pos u.property
    have hk0 : k 0 = firstIndex (N0Return.fine_pos 0) :=
      Fin.ext (SourceGrid.left_index_of_mem (N0Return.fine_pos 0) (hu ▸ hk 0))
    have hk' : (u : Plane) ∈ SourceGrid.cell N0Return.fine
        (faceIndex (firstIndex (N0Return.fine_pos 0)) (k 1)) := by
      rw [← hk0,faceIndex_self]; exact hk
    have h := face_cell_bound N0Return.legWindow1 N0Return.fine_pos _ (-1) (left (k 1))
      Leg1ScalarData.hull (left_center (k 1)) Leg1CertifiedCone.actual_derivative_encloses
      (left_valid (k 1)) hk' (by simpa using hu)
    norm_num only [Rat.cast_neg,Rat.cast_one,neg_one_mul] at h
    linarith
  · intro hu
    obtain ⟨k,hk⟩ := SourceGrid.exists_cell N0Return.fine_pos u.property
    by_cases hsmall : (k 1).val < 10
    · have h := refined_right ⟨(k 1).val,hsmall⟩ u hu (hk 1)
      simpa [Geometry.orientation] using h
    · have hk0 : k 0 = lastIndex (N0Return.fine_pos 0) := by
        refine Fin.ext ?_
        have h := SourceGrid.right_index_of_mem (N0Return.fine_pos 0) (hu ▸ hk 0)
        change (k 0).val = N0Return.fine 0-1
        omega
      have hk' : (u : Plane) ∈ SourceGrid.cell N0Return.fine
          (faceIndex (lastIndex (N0Return.fine_pos 0)) (k 1)) := by
        rw [← hk0,faceIndex_self]; exact hk
      have h := face_cell_bound N0Return.legWindow1 N0Return.fine_pos _ 1 (right (k 1))
        Leg1ScalarData.hull (right_center (k 1)) Leg1CertifiedCone.actual_derivative_encloses
        (right_valid (k 1) (by omega)) hk' (by simpa using hu)
      simpa only [Rat.cast_one,one_mul] using h

theorem all_nine_original_exit_margins (e : Fin 9) (u : HSet.square) :
    ((u : Plane) 0 = -1 → (Geometry.orientation e : ℝ) * (legWindows e).map u 0 ≤
      -1-(26790333939088202/10000000000000000 : ℝ)) ∧
    ((u : Plane) 0 = 1 → 1+(26790333939088202/10000000000000000 : ℝ) ≤
      (Geometry.orientation e : ℝ) * (legWindows e).map u 0) := by
  by_cases he : e = 1
  · subst e
    have h := bound u
    norm_num [threshold] at h ⊢
    exact h
  · exact eight_original_exit_margins e he u

end ABCFlow.ActualLeg1ExitMargin
