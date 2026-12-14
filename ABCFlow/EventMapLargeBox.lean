/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ABCGoal

/-! Existing whole-cell position enclosures bound every actual leg-map image
inside a large finite chart box. This supplies lift uniqueness on the torus;
no new integration, cone estimate or derivative enclosure is assumed. -/
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 65536
namespace ABCFlow
open Set

namespace EventImage

theorem map_abs_le_of_images {e : Fin 9} (B : SectionLegWindow e)
    {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j) (c : SourceGrid.Index n → Certificate)
    (hcheck : ∀ k, (c k).check n = true) (hE : ∀ k, (c k).Encloses B n k)
    (hb : ∀ k i, (-1000 : ℚ) ≤ ((c k).image i).lo ∧ ((c k).image i).hi ≤ 1000)
    (u : HSet.square) (i : Fin 2) : |B.map u i| ≤ 1000 := by
  obtain ⟨k, hk⟩ := SourceGrid.exists_cell hn u.property
  have hh := (c k).sound hn (hcheck k) B k (hE k) hk i
  have hlo : (-1000 : ℝ) ≤ ((c k).image i).lo := by exact_mod_cast (hb k i).1
  have hhi : (((c k).image i).hi : ℝ) ≤ 1000 := by exact_mod_cast (hb k i).2
  exact abs_le.mpr ⟨hlo.trans hh.1, hh.2.trans hhi⟩

end EventImage
namespace TiltedEventCell

theorem map_abs_le_of_images {e : Fin 9} (B : SectionLegWindow e)
    {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j) (c : SourceGrid.Index n → Certificate)
    (hcheck : ∀ k, (c k).data.check n = true) (hE : ∀ k, (c k).Encloses B n k)
    (hb : ∀ k i, (-1000 : ℚ) ≤ ((c k).data.result.image i).lo ∧
      ((c k).data.result.image i).hi ≤ 1000) :
    ∀ (u : HSet.square) (i : Fin 2), |B.map u i| ≤ 1000 :=
  EventImage.map_abs_le_of_images B hn (fun k => (c k).data.result)
    (fun k => (c k).data.result_check (hcheck k))
    (fun k => (c k).result_encloses hn (hcheck k) B k (hE k)) hb

end TiltedEventCell

namespace EventMapLargeBox

theorem leg0_images : ∀ (k : SourceGrid.Index N0Return.grid) (i : Fin 2),
    (-1000 : ℚ) ≤ ((N0EventCovering0.entryCert k).data.result.image i).lo ∧
      ((N0EventCovering0.entryCert k).data.result.image i).hi ≤ 1000 := by
  decide +kernel

theorem leg0_bound (u : HSet.square) (i : Fin 2) : |(legWindows 0).map u i| ≤ 1000 :=
  TiltedEventCell.map_abs_le_of_images N0Return.legWindow0 N0Return.grid_pos
    N0EventCovering0.entryCert N0EventCovering0.entry_check N0EventCovering0.entry_encloses leg0_images u i

theorem leg1_images : ∀ (k : SourceGrid.Index N0Return.grid) (i : Fin 2),
    (-1000 : ℚ) ≤ ((N0EventCovering1.entryCert k).data.result.image i).lo ∧
      ((N0EventCovering1.entryCert k).data.result.image i).hi ≤ 1000 := by
  decide +kernel

theorem leg1_bound (u : HSet.square) (i : Fin 2) : |(legWindows 1).map u i| ≤ 1000 :=
  TiltedEventCell.map_abs_le_of_images N0Return.legWindow1 N0Return.grid_pos
    N0EventCovering1.entryCert N0EventCovering1.entry_check N0EventCovering1.entry_encloses leg1_images u i

theorem leg2_images : ∀ (k : SourceGrid.Index Leg2.grid) (i : Fin 2),
    (-1000 : ℚ) ≤ ((Leg2EventCovering2.entryCert k).data.result.image i).lo ∧
      ((Leg2EventCovering2.entryCert k).data.result.image i).hi ≤ 1000 := by
  decide +kernel

theorem leg2_bound (u : HSet.square) (i : Fin 2) : |(legWindows 2).map u i| ≤ 1000 :=
  TiltedEventCell.map_abs_le_of_images Leg2.legWindow2 Leg2.grid_pos
    Leg2EventCovering2.entryCert Leg2EventCovering2.entry_check Leg2EventCovering2.entry_encloses leg2_images u i

theorem leg3_images : ∀ (k : SourceGrid.Index Leg3.grid) (i : Fin 2),
    (-1000 : ℚ) ≤ ((Leg3EventCovering3.entryCert k).data.result.image i).lo ∧
      ((Leg3EventCovering3.entryCert k).data.result.image i).hi ≤ 1000 := by
  decide +kernel

theorem leg3_bound (u : HSet.square) (i : Fin 2) : |(legWindows 3).map u i| ≤ 1000 :=
  TiltedEventCell.map_abs_le_of_images Leg3.legWindow3 Leg3.grid_pos
    Leg3EventCovering3.entryCert Leg3EventCovering3.entry_check Leg3EventCovering3.entry_encloses leg3_images u i

theorem leg4_images : ∀ (k : SourceGrid.Index Leg4.grid) (i : Fin 2),
    (-1000 : ℚ) ≤ ((Leg4EventCovering4.entryCert k).data.result.image i).lo ∧
      ((Leg4EventCovering4.entryCert k).data.result.image i).hi ≤ 1000 := by
  decide +kernel

theorem leg4_bound (u : HSet.square) (i : Fin 2) : |(legWindows 4).map u i| ≤ 1000 :=
  TiltedEventCell.map_abs_le_of_images Leg4.legWindow4 Leg4.grid_pos
    Leg4EventCovering4.entryCert Leg4EventCovering4.entry_check Leg4EventCovering4.entry_encloses leg4_images u i

theorem leg6_images : ∀ (k : SourceGrid.Index Leg6.grid) (i : Fin 2),
    (-1000 : ℚ) ≤ ((Leg6EventCovering6.entryCert k).data.result.image i).lo ∧
      ((Leg6EventCovering6.entryCert k).data.result.image i).hi ≤ 1000 := by
  decide +kernel

theorem leg6_bound (u : HSet.square) (i : Fin 2) : |(legWindows 6).map u i| ≤ 1000 :=
  TiltedEventCell.map_abs_le_of_images Leg6.legWindow6 Leg6.grid_pos
    Leg6EventCovering6.entryCert Leg6EventCovering6.entry_check Leg6EventCovering6.entry_encloses leg6_images u i

theorem leg7_images : ∀ (k : SourceGrid.Index Leg7.grid) (i : Fin 2),
    (-1000 : ℚ) ≤ ((Leg7EventCovering7.entryCert k).data.result.image i).lo ∧
      ((Leg7EventCovering7.entryCert k).data.result.image i).hi ≤ 1000 := by
  decide +kernel

theorem leg7_bound (u : HSet.square) (i : Fin 2) : |(legWindows 7).map u i| ≤ 1000 :=
  TiltedEventCell.map_abs_le_of_images Leg7.legWindow7 Leg7.grid_pos
    Leg7EventCovering7.entryCert Leg7EventCovering7.entry_check Leg7EventCovering7.entry_encloses leg7_images u i

theorem leg8_images : ∀ (k : SourceGrid.Index Leg8.grid) (i : Fin 2),
    (-1000 : ℚ) ≤ ((Leg8EventCovering8.entryCert k).data.result.image i).lo ∧
      ((Leg8EventCovering8.entryCert k).data.result.image i).hi ≤ 1000 := by
  decide +kernel

theorem leg8_bound (u : HSet.square) (i : Fin 2) : |(legWindows 8).map u i| ≤ 1000 :=
  TiltedEventCell.map_abs_le_of_images Leg8.legWindow8 Leg8.grid_pos
    Leg8EventCovering8.entryCert Leg8EventCovering8.entry_check Leg8EventCovering8.entry_encloses leg8_images u i

theorem leg5_images : ∀ (k : SourceGrid.Index M0EventSource.grid) (i : Fin 2),
    (-1000 : ℚ) ≤ ((M0EventCells.certificates k).result.image i).lo ∧
      ((M0EventCells.certificates k).result.image i).hi ≤ 1000 := by
  decide +kernel

theorem leg5_bound (u : HSet.square) (i : Fin 2) : |(legWindows 5).map u i| ≤ 1000 :=
  EventImage.map_abs_le_of_images M0QuadraticWindow.legWindow M0EventSource.grid_pos
    (fun k => (M0EventCells.certificates k).result)
    (fun k => (M0EventCells.certificates k).result_check (M0EventCells.accepted k))
    (fun k => (M0EventCells.certificates k).result_encloses M0EventSource.grid_pos
      (M0EventCells.accepted k) M0QuadraticWindow.legWindow k (M0EventCovering.cells_enclose k))
    leg5_images u i

end EventMapLargeBox

theorem legWindows_map_abs_le (e : Fin 9) (u : HSet.square) (i : Fin 2) :
    |(legWindows e).map u i| ≤ 1000 := by
  fin_cases e
  · exact EventMapLargeBox.leg0_bound u i
  · exact EventMapLargeBox.leg1_bound u i
  · exact EventMapLargeBox.leg2_bound u i
  · exact EventMapLargeBox.leg3_bound u i
  · exact EventMapLargeBox.leg4_bound u i
  · exact EventMapLargeBox.leg5_bound u i
  · exact EventMapLargeBox.leg6_bound u i
  · exact EventMapLargeBox.leg7_bound u i
  · exact EventMapLargeBox.leg8_bound u i

end ABCFlow
