/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ActualHorseshoeIntegration

/-! The literal manuscript entry margin on the original nine source squares.
Only the center values of the existing event-covering certificates and the
certified actual derivative hulls are used. The original section maps and exact
binary64 charts are unchanged. -/
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 16000000
namespace ABCFlow.ActualEntryMargin
open Set

def strip : RationalInterval :=
  ⟨-4515989180970255 / 10000000000000000, 4515989180970255 / 10000000000000000⟩

def Valid (n : Fin 2 → ℕ) (C : SourceGrid.Index n → RationalInterval)
    (D : ConeHullCertificate.Box) : Prop :=
  ∀ k, (RationalInterval.meanValue (C k) ![D.c, D.d]
    (SourceGrid.offsetBox n)).Included strip

instance (n : Fin 2 → ℕ) (C : SourceGrid.Index n → RationalInterval)
    (D : ConeHullCertificate.Box) : Decidable (Valid n C D) := by
  unfold Valid
  infer_instance

theorem from_centers {e : Fin 9} (B : SectionLegWindow e)
    {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j)
    (C : SourceGrid.Index n → RationalInterval) (D : ConeHullCertificate.Box)
    (hC : ∀ k, B.map (fun j => (SourceGrid.parameterCenter n k j : ℝ)) 1 ∈ C k)
    (hD : ConeSecants.Encloses B.mapDerivative HSet.square D)
    (hvalid : Valid n C D) (u : HSet.square) : B.map u 1 ∈ strip := by
  obtain ⟨k, hk⟩ := SourceGrid.exists_cell hn u.property
  apply RationalInterval.mem_of_included (hvalid k)
  refine RationalInterval.meanValue_mem (SourceGrid.cell_convex n k)
    (f := fun v : Plane => B.map v 1)
    (f' := fun v => (ContinuousLinearMap.proj 1).comp (B.mapDerivative v))
    (c := fun j => (SourceGrid.parameterCenter n k j : ℝ))
    (C := C k) (J := ![D.c, D.d]) (V := SourceGrid.offsetBox n)
    ?_ (SourceGrid.center_mem_cell k) hk (hC k) ?_ (SourceGrid.offsets_mem hk)
  · intro v hv
    have hd := (B.map_hasFDerivWithinAt
      ⟨v, SourceGrid.cell_subset_square hn k hv⟩).mono
      (SourceGrid.cell_subset_square hn k)
    exact (hasFDerivAt_apply 1 (B.map v)).comp_hasFDerivWithinAt v hd
  · intro v hv j
    have h := hD v (SourceGrid.cell_subset_square hn k hv)
    fin_cases j
    · exact h.2.2.1
    · exact h.2.2.2

-- Generated actual applications.

def centers0 (k : SourceGrid.Index N0Return.grid) : RationalInterval :=
  (N0EventCovering0.entryCert k).data.result.centerValue 1

theorem valid0 : Valid N0Return.grid centers0 Leg0ScalarData.hull := by
  decide +kernel

theorem bound0 (u : HSet.square) : N0Return.legWindow0.map u 1 ∈ strip := by
  apply from_centers N0Return.legWindow0 N0Return.grid_pos centers0 Leg0ScalarData.hull
    ?_ Leg0CertifiedCone.actual_derivative_encloses valid0 u
  intro k
  exact ((N0EventCovering0.entryCert k).result_encloses N0Return.grid_pos
      (N0EventCovering0.entry_check k) N0Return.legWindow0 k (N0EventCovering0.entry_encloses k)).1 1

def centers1 (k : SourceGrid.Index N0Return.grid) : RationalInterval :=
  (N0EventCovering1.entryCert k).data.result.centerValue 1

theorem valid1 : Valid N0Return.grid centers1 Leg1ScalarData.hull := by
  decide +kernel

theorem bound1 (u : HSet.square) : N0Return.legWindow1.map u 1 ∈ strip := by
  apply from_centers N0Return.legWindow1 N0Return.grid_pos centers1 Leg1ScalarData.hull
    ?_ Leg1CertifiedCone.actual_derivative_encloses valid1 u
  intro k
  exact ((N0EventCovering1.entryCert k).result_encloses N0Return.grid_pos
      (N0EventCovering1.entry_check k) N0Return.legWindow1 k (N0EventCovering1.entry_encloses k)).1 1

def centers2 (k : SourceGrid.Index Leg2.grid) : RationalInterval :=
  (Leg2EventCovering2.entryCert k).data.result.centerValue 1

theorem valid2 : Valid Leg2.grid centers2 Leg2ScalarData.hull := by
  decide +kernel

theorem bound2 (u : HSet.square) : Leg2.legWindow2.map u 1 ∈ strip := by
  apply from_centers Leg2.legWindow2 Leg2.grid_pos centers2 Leg2ScalarData.hull
    ?_ Leg2CertifiedCone.actual_derivative_encloses valid2 u
  intro k
  exact ((Leg2EventCovering2.entryCert k).result_encloses Leg2.grid_pos
      (Leg2EventCovering2.entry_check k) Leg2.legWindow2 k (Leg2EventCovering2.entry_encloses k)).1 1

def centers3 (k : SourceGrid.Index Leg3.grid) : RationalInterval :=
  (Leg3EventCovering3.entryCert k).data.result.centerValue 1

theorem valid3 : Valid Leg3.grid centers3 Leg3ScalarData.hull := by
  decide +kernel

theorem bound3 (u : HSet.square) : Leg3.legWindow3.map u 1 ∈ strip := by
  apply from_centers Leg3.legWindow3 Leg3.grid_pos centers3 Leg3ScalarData.hull
    ?_ Leg3CertifiedCone.actual_derivative_encloses valid3 u
  intro k
  exact ((Leg3EventCovering3.entryCert k).result_encloses Leg3.grid_pos
      (Leg3EventCovering3.entry_check k) Leg3.legWindow3 k (Leg3EventCovering3.entry_encloses k)).1 1

def centers4 (k : SourceGrid.Index Leg4.grid) : RationalInterval :=
  (Leg4EventCovering4.entryCert k).data.result.centerValue 1

theorem valid4 : Valid Leg4.grid centers4 Leg4ScalarData.hull := by
  decide +kernel

theorem bound4 (u : HSet.square) : Leg4.legWindow4.map u 1 ∈ strip := by
  apply from_centers Leg4.legWindow4 Leg4.grid_pos centers4 Leg4ScalarData.hull
    ?_ Leg4CertifiedCone.actual_derivative_encloses valid4 u
  intro k
  exact ((Leg4EventCovering4.entryCert k).result_encloses Leg4.grid_pos
      (Leg4EventCovering4.entry_check k) Leg4.legWindow4 k (Leg4EventCovering4.entry_encloses k)).1 1

def centers5 (k : SourceGrid.Index M0EventSource.grid) : RationalInterval :=
  (M0EventCells.certificates k).result.centerValue 1

theorem valid5 : Valid M0EventSource.grid centers5 M0CertifiedCone.hull := by
  decide +kernel

theorem bound5 (u : HSet.square) : M0QuadraticWindow.legWindow.map u 1 ∈ strip := by
  apply from_centers M0QuadraticWindow.legWindow M0EventSource.grid_pos centers5 M0CertifiedCone.hull
    ?_ M0CertifiedCone.actual_derivative_encloses valid5 u
  intro k
  exact ((M0EventCells.certificates k).result_encloses M0EventSource.grid_pos
      (M0EventCells.accepted k) M0QuadraticWindow.legWindow k (M0EventCovering.cells_enclose k)).1 1

def centers6 (k : SourceGrid.Index Leg6.grid) : RationalInterval :=
  (Leg6EventCovering6.entryCert k).data.result.centerValue 1

theorem valid6 : Valid Leg6.grid centers6 Leg6ScalarData.hull := by
  decide +kernel

theorem bound6 (u : HSet.square) : Leg6.legWindow6.map u 1 ∈ strip := by
  apply from_centers Leg6.legWindow6 Leg6.grid_pos centers6 Leg6ScalarData.hull
    ?_ Leg6CertifiedCone.actual_derivative_encloses valid6 u
  intro k
  exact ((Leg6EventCovering6.entryCert k).result_encloses Leg6.grid_pos
      (Leg6EventCovering6.entry_check k) Leg6.legWindow6 k (Leg6EventCovering6.entry_encloses k)).1 1

def centers7 (k : SourceGrid.Index Leg7.grid) : RationalInterval :=
  (Leg7EventCovering7.entryCert k).data.result.centerValue 1

theorem valid7 : Valid Leg7.grid centers7 Leg7ScalarData.hull := by
  decide +kernel

theorem bound7 (u : HSet.square) : Leg7.legWindow7.map u 1 ∈ strip := by
  apply from_centers Leg7.legWindow7 Leg7.grid_pos centers7 Leg7ScalarData.hull
    ?_ Leg7CertifiedCone.actual_derivative_encloses valid7 u
  intro k
  exact ((Leg7EventCovering7.entryCert k).result_encloses Leg7.grid_pos
      (Leg7EventCovering7.entry_check k) Leg7.legWindow7 k (Leg7EventCovering7.entry_encloses k)).1 1

def centers8 (k : SourceGrid.Index Leg8.grid) : RationalInterval :=
  (Leg8EventCovering8.entryCert k).data.result.centerValue 1

theorem valid8 : Valid Leg8.grid centers8 Leg8ScalarData.hull := by
  decide +kernel

theorem bound8 (u : HSet.square) : Leg8.legWindow8.map u 1 ∈ strip := by
  apply from_centers Leg8.legWindow8 Leg8.grid_pos centers8 Leg8ScalarData.hull
    ?_ Leg8CertifiedCone.actual_derivative_encloses valid8 u
  intro k
  exact ((Leg8EventCovering8.entryCert k).result_encloses Leg8.grid_pos
      (Leg8EventCovering8.entry_check k) Leg8.legWindow8 k (Leg8EventCovering8.entry_encloses k)).1 1

theorem all_nine_entry_strip (e : Fin 9) (u : HSet.square) :
    -1 + (5484010819029745 / 10000000000000000 : ℝ) ≤ (legWindows e).map u 1 ∧
    (legWindows e).map u 1 ≤ 1 - (5484010819029745 / 10000000000000000 : ℝ) := by
  have h : (legWindows e).map u 1 ∈ strip := by
    fin_cases e
    · exact bound0 u
    · exact bound1 u
    · exact bound2 u
    · exact bound3 u
    · exact bound4 u
    · exact bound5 u
    · exact bound6 u
    · exact bound7 u
    · exact bound8 u
  change (strip.lo : ℝ) ≤ _ ∧ _ ≤ (strip.hi : ℝ) at h
  norm_num [strip] at h ⊢
  exact h

end ABCFlow.ActualEntryMargin
