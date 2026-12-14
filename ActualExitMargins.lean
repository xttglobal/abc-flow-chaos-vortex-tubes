/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ActualHorseshoeIntegration

/-! The unchanged literal exit overshoot on eight original legs.
Leg 1 is explicitly excluded. Exact closed faces use a one-sided displacement
from the already accepted nearby sample, with actual derivative enclosures. -/
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 32000000
namespace ABCFlow.ActualExitMargins
open Set EventImage

def threshold : ℚ := 36790333939088202 / 10000000000000000

def faceOffsets (n : Fin 2 → ℕ) (k : SourceGrid.Index n) (side : ℚ) :
    Fin 2 → RationalInterval :=
  ![RationalInterval.point (side - SourceGrid.parameterCenter n k 0), SourceGrid.offsetBox n 1]

def outwardImage (e : Fin 9) (n : Fin 2 → ℕ) (k : SourceGrid.Index n)
    (side : ℚ) (C : RationalInterval) (D : ConeHullCertificate.Box) : RationalInterval :=
  (RationalInterval.point (side * (Geometry.orientation e : ℚ))).mul
    (RationalInterval.meanValue C ![D.a,D.b] (faceOffsets n k side))

theorem face_cell_bound {e : Fin 9} (B : SectionLegWindow e)
    {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j) (k : SourceGrid.Index n)
    (side : ℚ) (C : RationalInterval) (D : ConeHullCertificate.Box)
    (hC : B.map (fun j => (SourceGrid.parameterCenter n k j : ℝ)) 0 ∈ C)
    (hD : ConeSecants.Encloses B.mapDerivative HSet.square D)
    (hvalid : threshold ≤ (outwardImage e n k side C D).lo)
    {u : Plane} (hu : u ∈ SourceGrid.cell n k) (hface : u 0 = (side : ℝ)) :
    (threshold : ℝ) ≤ (side : ℝ) * (Geometry.orientation e : ℝ) * B.map u 0 := by
  have hm : B.map u 0 ∈ RationalInterval.meanValue C ![D.a,D.b] (faceOffsets n k side) := by
    refine RationalInterval.meanValue_mem (SourceGrid.cell_convex n k)
      (f := fun v : Plane => B.map v 0)
      (f' := fun v => (ContinuousLinearMap.proj 0).comp (B.mapDerivative v))
      (c := fun j => (SourceGrid.parameterCenter n k j : ℝ))
      (C := C) (J := ![D.a,D.b]) (V := faceOffsets n k side)
      ?_ (SourceGrid.center_mem_cell k) hu hC ?_ ?_
    · intro v hv
      have hd := (B.map_hasFDerivWithinAt
        ⟨v, SourceGrid.cell_subset_square hn k hv⟩).mono
        (SourceGrid.cell_subset_square hn k)
      exact (hasFDerivAt_apply 0 (B.map v)).comp_hasFDerivWithinAt v hd
    · intro v hv j
      have h := hD v (SourceGrid.cell_subset_square hn k hv)
      fin_cases j
      · exact h.1
      · exact h.2.1
    · intro j
      fin_cases j
      · change u 0 - (SourceGrid.parameterCenter n k 0 : ℝ) ∈
          RationalInterval.point (side - SourceGrid.parameterCenter n k 0)
        rw [hface]
        simpa only [Rat.cast_sub] using
          RationalInterval.mem_point (side - SourceGrid.parameterCenter n k 0)
      · exact SourceGrid.offsets_mem hu 1
  have hs : (side : ℝ) * (Geometry.orientation e : ℝ) * B.map u 0 ∈
      outwardImage e n k side C D := by
    simpa only [outwardImage,Rat.cast_mul,Rat.cast_intCast] using!
      RationalInterval.mul_mem (RationalInterval.mem_point (side * (Geometry.orientation e : ℚ))) hm
  exact (show (threshold : ℝ) ≤ ((outwardImage e n k side C D).lo : ℝ) by
    exact_mod_cast hvalid).trans hs.1

def Valid (e : Fin 9) (n : Fin 2 → ℕ) (hn : ∀ j, 0 < n j)
    (L R : Fin (n 1) → RationalInterval) (D : ConeHullCertificate.Box) : Prop :=
  ∀ b, threshold ≤ (outwardImage e n (faceIndex (firstIndex (hn 0)) b) (-1) (L b) D).lo ∧
    threshold ≤ (outwardImage e n (faceIndex (lastIndex (hn 0)) b) 1 (R b) D).lo

instance (e : Fin 9) (n : Fin 2 → ℕ) (hn : ∀ j, 0 < n j)
    (L R : Fin (n 1) → RationalInterval) (D : ConeHullCertificate.Box) :
    Decidable (Valid e n hn L R D) := by unfold Valid; infer_instance

theorem from_centers {e : Fin 9} (B : SectionLegWindow e)
    {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j)
    (L R : Fin (n 1) → RationalInterval) (D : ConeHullCertificate.Box)
    (hL : ∀ b, B.map (fun j =>
      (SourceGrid.parameterCenter n (faceIndex (firstIndex (hn 0)) b) j : ℝ)) 0 ∈ L b)
    (hR : ∀ b, B.map (fun j =>
      (SourceGrid.parameterCenter n (faceIndex (lastIndex (hn 0)) b) j : ℝ)) 0 ∈ R b)
    (hD : ConeSecants.Encloses B.mapDerivative HSet.square D)
    (hvalid : Valid e n hn L R D) (u : HSet.square) :
    ((u : Plane) 0 = -1 → (Geometry.orientation e : ℝ) * B.map u 0 ≤ -(threshold : ℝ)) ∧
    ((u : Plane) 0 = 1 → (threshold : ℝ) ≤ (Geometry.orientation e : ℝ) * B.map u 0) := by
  constructor
  · intro hu
    obtain ⟨k,hk⟩ := SourceGrid.exists_cell hn u.property
    have hk0 : k 0 = firstIndex (hn 0) :=
      Fin.ext (SourceGrid.left_index_of_mem (hn 0) (hu ▸ hk 0))
    have hk' : (u : Plane) ∈ SourceGrid.cell n (faceIndex (firstIndex (hn 0)) (k 1)) := by
      rw [← hk0,faceIndex_self]; exact hk
    have h := face_cell_bound B hn _ (-1) (L (k 1)) D (hL (k 1)) hD
      (hvalid (k 1)).1 hk' (by simpa using hu)
    norm_num only [Rat.cast_neg,Rat.cast_one,neg_one_mul] at h
    linarith
  · intro hu
    obtain ⟨k,hk⟩ := SourceGrid.exists_cell hn u.property
    have hk0 : k 0 = lastIndex (hn 0) := by
      refine Fin.ext ?_
      have h := SourceGrid.right_index_of_mem (hn 0) (hu ▸ hk 0)
      change (k 0).val = n 0 - 1
      omega
    have hk' : (u : Plane) ∈ SourceGrid.cell n (faceIndex (lastIndex (hn 0)) (k 1)) := by
      rw [← hk0,faceIndex_self]; exact hk
    have h := face_cell_bound B hn _ 1 (R (k 1)) D (hR (k 1)) hD
      (hvalid (k 1)).2 hk' (by simpa using hu)
    simpa only [Rat.cast_one,one_mul] using h

-- Generated actual applications.

def left0 (b : Fin (N0Return.fine 1)) : RationalInterval :=
  (N0EventCovering0.leftCert b).data.result.centerValue 0

def right0 (b : Fin (N0Return.fine 1)) : RationalInterval :=
  (N0EventCovering0.rightCert b).data.result.centerValue 0

theorem valid0 : Valid 0 N0Return.fine N0Return.fine_pos left0 right0 Leg0ScalarData.hull := by
  decide +kernel

theorem bound0 (u : HSet.square) :
    ((u : Plane) 0 = -1 → (Geometry.orientation 0 : ℝ) * N0Return.legWindow0.map u 0 ≤ -(threshold : ℝ)) ∧
    ((u : Plane) 0 = 1 → (threshold : ℝ) ≤ (Geometry.orientation 0 : ℝ) * N0Return.legWindow0.map u 0) := by
  apply from_centers N0Return.legWindow0 N0Return.fine_pos left0 right0 Leg0ScalarData.hull
    ?_ ?_ Leg0CertifiedCone.actual_derivative_encloses valid0 u
  · intro b
    exact ((N0EventCovering0.leftCert b).result_encloses N0Return.fine_pos
      (N0EventCovering0.left_check b) N0Return.legWindow0 _ (N0EventCovering0.leftCell b).encloses).1 0
  · intro b
    exact ((N0EventCovering0.rightCert b).result_encloses N0Return.fine_pos
      (N0EventCovering0.right_check b) N0Return.legWindow0 _ (N0EventCovering0.rightCell b).encloses).1 0

def left2 (b : Fin (Leg2.fine 1)) : RationalInterval :=
  (Leg2EventCovering2.leftCert b).data.result.centerValue 0

def right2 (b : Fin (Leg2.fine 1)) : RationalInterval :=
  (Leg2EventCovering2.rightCert b).data.result.centerValue 0

theorem valid2 : Valid 2 Leg2.fine Leg2.fine_pos left2 right2 Leg2ScalarData.hull := by
  decide +kernel

theorem bound2 (u : HSet.square) :
    ((u : Plane) 0 = -1 → (Geometry.orientation 2 : ℝ) * Leg2.legWindow2.map u 0 ≤ -(threshold : ℝ)) ∧
    ((u : Plane) 0 = 1 → (threshold : ℝ) ≤ (Geometry.orientation 2 : ℝ) * Leg2.legWindow2.map u 0) := by
  apply from_centers Leg2.legWindow2 Leg2.fine_pos left2 right2 Leg2ScalarData.hull
    ?_ ?_ Leg2CertifiedCone.actual_derivative_encloses valid2 u
  · intro b
    exact ((Leg2EventCovering2.leftCert b).result_encloses Leg2.fine_pos
      (Leg2EventCovering2.left_check b) Leg2.legWindow2 _ (Leg2EventCovering2.leftCell b).encloses).1 0
  · intro b
    exact ((Leg2EventCovering2.rightCert b).result_encloses Leg2.fine_pos
      (Leg2EventCovering2.right_check b) Leg2.legWindow2 _ (Leg2EventCovering2.rightCell b).encloses).1 0

def left3 (b : Fin (Leg3.fine 1)) : RationalInterval :=
  (Leg3EventCovering3.leftCert b).data.result.centerValue 0

def right3 (b : Fin (Leg3.fine 1)) : RationalInterval :=
  (Leg3EventCovering3.rightCert b).data.result.centerValue 0

theorem valid3 : Valid 3 Leg3.fine Leg3.fine_pos left3 right3 Leg3ScalarData.hull := by
  decide +kernel

theorem bound3 (u : HSet.square) :
    ((u : Plane) 0 = -1 → (Geometry.orientation 3 : ℝ) * Leg3.legWindow3.map u 0 ≤ -(threshold : ℝ)) ∧
    ((u : Plane) 0 = 1 → (threshold : ℝ) ≤ (Geometry.orientation 3 : ℝ) * Leg3.legWindow3.map u 0) := by
  apply from_centers Leg3.legWindow3 Leg3.fine_pos left3 right3 Leg3ScalarData.hull
    ?_ ?_ Leg3CertifiedCone.actual_derivative_encloses valid3 u
  · intro b
    exact ((Leg3EventCovering3.leftCert b).result_encloses Leg3.fine_pos
      (Leg3EventCovering3.left_check b) Leg3.legWindow3 _ (Leg3EventCovering3.leftCell b).encloses).1 0
  · intro b
    exact ((Leg3EventCovering3.rightCert b).result_encloses Leg3.fine_pos
      (Leg3EventCovering3.right_check b) Leg3.legWindow3 _ (Leg3EventCovering3.rightCell b).encloses).1 0

def left4 (b : Fin (Leg4.fine 1)) : RationalInterval :=
  (Leg4EventCovering4.leftCert b).data.result.centerValue 0

def right4 (b : Fin (Leg4.fine 1)) : RationalInterval :=
  (Leg4EventCovering4.rightCert b).data.result.centerValue 0

theorem valid4 : Valid 4 Leg4.fine Leg4.fine_pos left4 right4 Leg4ScalarData.hull := by
  decide +kernel

theorem bound4 (u : HSet.square) :
    ((u : Plane) 0 = -1 → (Geometry.orientation 4 : ℝ) * Leg4.legWindow4.map u 0 ≤ -(threshold : ℝ)) ∧
    ((u : Plane) 0 = 1 → (threshold : ℝ) ≤ (Geometry.orientation 4 : ℝ) * Leg4.legWindow4.map u 0) := by
  apply from_centers Leg4.legWindow4 Leg4.fine_pos left4 right4 Leg4ScalarData.hull
    ?_ ?_ Leg4CertifiedCone.actual_derivative_encloses valid4 u
  · intro b
    exact ((Leg4EventCovering4.leftCert b).result_encloses Leg4.fine_pos
      (Leg4EventCovering4.left_check b) Leg4.legWindow4 _ (Leg4EventCovering4.leftCell b).encloses).1 0
  · intro b
    exact ((Leg4EventCovering4.rightCert b).result_encloses Leg4.fine_pos
      (Leg4EventCovering4.right_check b) Leg4.legWindow4 _ (Leg4EventCovering4.rightCell b).encloses).1 0

def left5 (b : Fin (M0EventSource.grid 1)) : RationalInterval :=
  (M0EventCells.certificates (faceIndex (firstIndex (M0EventSource.grid_pos 0)) b)).result.centerValue 0

def right5 (b : Fin (M0EventSource.grid 1)) : RationalInterval :=
  (M0EventCells.certificates (faceIndex (lastIndex (M0EventSource.grid_pos 0)) b)).result.centerValue 0

theorem valid5 : Valid 5 M0EventSource.grid M0EventSource.grid_pos left5 right5 M0CertifiedCone.hull := by
  decide +kernel

theorem bound5 (u : HSet.square) :
    ((u : Plane) 0 = -1 → (Geometry.orientation 5 : ℝ) * M0QuadraticWindow.legWindow.map u 0 ≤ -(threshold : ℝ)) ∧
    ((u : Plane) 0 = 1 → (threshold : ℝ) ≤ (Geometry.orientation 5 : ℝ) * M0QuadraticWindow.legWindow.map u 0) := by
  apply from_centers M0QuadraticWindow.legWindow M0EventSource.grid_pos left5 right5 M0CertifiedCone.hull
    ?_ ?_ M0CertifiedCone.actual_derivative_encloses valid5 u
  · intro b
    exact ((M0EventCells.certificates (faceIndex (firstIndex (M0EventSource.grid_pos 0)) b)).result_encloses M0EventSource.grid_pos
      (M0EventCells.accepted _) M0QuadraticWindow.legWindow _ (M0EventCovering.cells_enclose _)).1 0
  · intro b
    exact ((M0EventCells.certificates (faceIndex (lastIndex (M0EventSource.grid_pos 0)) b)).result_encloses M0EventSource.grid_pos
      (M0EventCells.accepted _) M0QuadraticWindow.legWindow _ (M0EventCovering.cells_enclose _)).1 0

def left6 (b : Fin (Leg6.fine 1)) : RationalInterval :=
  (Leg6EventCovering6.leftCert b).data.result.centerValue 0

def right6 (b : Fin (Leg6.fine 1)) : RationalInterval :=
  (Leg6EventCovering6.rightCert b).data.result.centerValue 0

theorem valid6 : Valid 6 Leg6.fine Leg6.fine_pos left6 right6 Leg6ScalarData.hull := by
  decide +kernel

theorem bound6 (u : HSet.square) :
    ((u : Plane) 0 = -1 → (Geometry.orientation 6 : ℝ) * Leg6.legWindow6.map u 0 ≤ -(threshold : ℝ)) ∧
    ((u : Plane) 0 = 1 → (threshold : ℝ) ≤ (Geometry.orientation 6 : ℝ) * Leg6.legWindow6.map u 0) := by
  apply from_centers Leg6.legWindow6 Leg6.fine_pos left6 right6 Leg6ScalarData.hull
    ?_ ?_ Leg6CertifiedCone.actual_derivative_encloses valid6 u
  · intro b
    exact ((Leg6EventCovering6.leftCert b).result_encloses Leg6.fine_pos
      (Leg6EventCovering6.left_check b) Leg6.legWindow6 _ (Leg6EventCovering6.leftCell b).encloses).1 0
  · intro b
    exact ((Leg6EventCovering6.rightCert b).result_encloses Leg6.fine_pos
      (Leg6EventCovering6.right_check b) Leg6.legWindow6 _ (Leg6EventCovering6.rightCell b).encloses).1 0

def left7 (b : Fin (Leg7.fine 1)) : RationalInterval :=
  (Leg7EventCovering7.leftCert b).data.result.centerValue 0

def right7 (b : Fin (Leg7.fine 1)) : RationalInterval :=
  (Leg7EventCovering7.rightCert b).data.result.centerValue 0

theorem valid7 : Valid 7 Leg7.fine Leg7.fine_pos left7 right7 Leg7ScalarData.hull := by
  decide +kernel

theorem bound7 (u : HSet.square) :
    ((u : Plane) 0 = -1 → (Geometry.orientation 7 : ℝ) * Leg7.legWindow7.map u 0 ≤ -(threshold : ℝ)) ∧
    ((u : Plane) 0 = 1 → (threshold : ℝ) ≤ (Geometry.orientation 7 : ℝ) * Leg7.legWindow7.map u 0) := by
  apply from_centers Leg7.legWindow7 Leg7.fine_pos left7 right7 Leg7ScalarData.hull
    ?_ ?_ Leg7CertifiedCone.actual_derivative_encloses valid7 u
  · intro b
    exact ((Leg7EventCovering7.leftCert b).result_encloses Leg7.fine_pos
      (Leg7EventCovering7.left_check b) Leg7.legWindow7 _ (Leg7EventCovering7.leftCell b).encloses).1 0
  · intro b
    exact ((Leg7EventCovering7.rightCert b).result_encloses Leg7.fine_pos
      (Leg7EventCovering7.right_check b) Leg7.legWindow7 _ (Leg7EventCovering7.rightCell b).encloses).1 0

def left8 (b : Fin (Leg8.fine 1)) : RationalInterval :=
  (Leg8EventCovering8.leftCert b).data.result.centerValue 0

def right8 (b : Fin (Leg8.fine 1)) : RationalInterval :=
  (Leg8EventCovering8.rightCert b).data.result.centerValue 0

theorem valid8 : Valid 8 Leg8.fine Leg8.fine_pos left8 right8 Leg8ScalarData.hull := by
  decide +kernel

theorem bound8 (u : HSet.square) :
    ((u : Plane) 0 = -1 → (Geometry.orientation 8 : ℝ) * Leg8.legWindow8.map u 0 ≤ -(threshold : ℝ)) ∧
    ((u : Plane) 0 = 1 → (threshold : ℝ) ≤ (Geometry.orientation 8 : ℝ) * Leg8.legWindow8.map u 0) := by
  apply from_centers Leg8.legWindow8 Leg8.fine_pos left8 right8 Leg8ScalarData.hull
    ?_ ?_ Leg8CertifiedCone.actual_derivative_encloses valid8 u
  · intro b
    exact ((Leg8EventCovering8.leftCert b).result_encloses Leg8.fine_pos
      (Leg8EventCovering8.left_check b) Leg8.legWindow8 _ (Leg8EventCovering8.leftCell b).encloses).1 0
  · intro b
    exact ((Leg8EventCovering8.rightCert b).result_encloses Leg8.fine_pos
      (Leg8EventCovering8.right_check b) Leg8.legWindow8 _ (Leg8EventCovering8.rightCell b).encloses).1 0

theorem eight_original_exit_margins (e : Fin 9) (hne : e ≠ 1) (u : HSet.square) :
    ((u : Plane) 0 = -1 → (Geometry.orientation e : ℝ) * (legWindows e).map u 0 ≤
      -1 - (26790333939088202 / 10000000000000000 : ℝ)) ∧
    ((u : Plane) 0 = 1 → 1 + (26790333939088202 / 10000000000000000 : ℝ) ≤
      (Geometry.orientation e : ℝ) * (legWindows e).map u 0) := by
  have h :
      ((u : Plane) 0 = -1 → (Geometry.orientation e : ℝ) * (legWindows e).map u 0 ≤ -(threshold : ℝ)) ∧
      ((u : Plane) 0 = 1 → (threshold : ℝ) ≤ (Geometry.orientation e : ℝ) * (legWindows e).map u 0) := by
    fin_cases e
    · exact bound0 u
    · exact (hne rfl).elim
    · exact bound2 u
    · exact bound3 u
    · exact bound4 u
    · exact bound5 u
    · exact bound6 u
    · exact bound7 u
    · exact bound8 u
  norm_num [threshold] at h ⊢
  exact h

end ABCFlow.ActualExitMargins
