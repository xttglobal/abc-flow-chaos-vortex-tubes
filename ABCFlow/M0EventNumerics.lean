/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0EventCells.Cell0
import ABCFlow.M0EventCells.Cell1
import ABCFlow.M0EventCells.Cell2
import ABCFlow.M0EventCells.Cell3
import ABCFlow.M0EventCells.Cell4
import ABCFlow.M0EventCells.Cell5
import ABCFlow.M0EventCells.Cell6
import ABCFlow.M0EventCells.Cell7
import ABCFlow.M0EventCells.Cell8
import ABCFlow.M0EventCells.Cell9
import ABCFlow.M0EventCells.Cell10
import ABCFlow.M0EventCells.Cell11
import ABCFlow.M0EventCells.Cell12
import ABCFlow.M0EventCells.Cell13
import ABCFlow.M0EventCells.Cell14
import ABCFlow.M0EventCells.Cell15
import ABCFlow.M0EventCells.Cell16
import ABCFlow.M0EventCells.Cell17
import ABCFlow.M0EventCells.Cell18
import ABCFlow.M0EventCells.Cell19
import ABCFlow.M0EventCells.Cell20
import ABCFlow.M0EventCells.Cell21
import ABCFlow.M0EventCells.Cell22
import ABCFlow.M0EventCells.Cell23
import ABCFlow.M0EventCells.Cell24
import ABCFlow.M0EventCells.Cell25
import ABCFlow.M0EventCells.Cell26
import ABCFlow.M0EventCells.Cell27
import ABCFlow.M0EventCells.Cell28
import ABCFlow.M0EventCells.Cell29
import ABCFlow.M0EventCells.Cell30
import ABCFlow.M0EventCells.Cell31
import ABCFlow.M0EventCells.Cell32
import ABCFlow.M0EventCells.Cell33
import ABCFlow.M0EventCells.Cell34
import ABCFlow.M0EventCells.Cell35
import ABCFlow.M0EventCells.Cell36
import ABCFlow.M0EventCells.Cell37
import ABCFlow.M0EventCells.Cell38
import ABCFlow.M0EventCells.Cell39
import ABCFlow.M0EventCells.Cell40
import ABCFlow.M0EventCells.Cell41
import ABCFlow.M0EventCells.Cell42
import ABCFlow.M0EventCells.Cell43
import ABCFlow.M0EventCells.Cell44
import ABCFlow.M0EventCells.Cell45
import ABCFlow.M0EventCells.Cell46
import ABCFlow.M0EventCells.Cell47
import ABCFlow.M0EventCells.Cell48
import ABCFlow.M0EventCells.Cell49
import ABCFlow.M0EventCells.Cell50
import ABCFlow.M0EventCells.Cell51
import ABCFlow.M0EventCells.Cell52
import ABCFlow.M0EventCells.Cell53
import ABCFlow.M0EventCells.Cell54
import ABCFlow.M0EventCells.Cell55
import ABCFlow.M0EventCells.Cell56
import ABCFlow.M0EventCells.Cell57
import ABCFlow.M0EventCells.Cell58
import ABCFlow.M0EventCells.Cell59
import ABCFlow.M0EventCells.Cell60
import ABCFlow.M0EventCells.Cell61
import ABCFlow.M0EventCells.Cell62
import ABCFlow.M0EventCells.Cell63
import ABCFlow.M0EventCell

set_option autoImplicit false

namespace ABCFlow.M0EventCells

open M0EventSource

def verified (s t : Fin 8) : VerifiedCell (index s t) :=
  match s, t with
  | 0, 0 => ⟨Cell0.sample, Cell0.certificate, Cell0.sample_accepted,
      (by decide +kernel), rfl, Cell0.accepted, Cell0.box_valid,
      Cell0.time_mem, Cell0.speed_le⟩
  | 0, 1 => ⟨Cell1.sample, Cell1.certificate, Cell1.sample_accepted,
      (by decide +kernel), rfl, Cell1.accepted, Cell1.box_valid,
      Cell1.time_mem, Cell1.speed_le⟩
  | 0, 2 => ⟨Cell2.sample, Cell2.certificate, Cell2.sample_accepted,
      (by decide +kernel), rfl, Cell2.accepted, Cell2.box_valid,
      Cell2.time_mem, Cell2.speed_le⟩
  | 0, 3 => ⟨Cell3.sample, Cell3.certificate, Cell3.sample_accepted,
      (by decide +kernel), rfl, Cell3.accepted, Cell3.box_valid,
      Cell3.time_mem, Cell3.speed_le⟩
  | 0, 4 => ⟨Cell4.sample, Cell4.certificate, Cell4.sample_accepted,
      (by decide +kernel), rfl, Cell4.accepted, Cell4.box_valid,
      Cell4.time_mem, Cell4.speed_le⟩
  | 0, 5 => ⟨Cell5.sample, Cell5.certificate, Cell5.sample_accepted,
      (by decide +kernel), rfl, Cell5.accepted, Cell5.box_valid,
      Cell5.time_mem, Cell5.speed_le⟩
  | 0, 6 => ⟨Cell6.sample, Cell6.certificate, Cell6.sample_accepted,
      (by decide +kernel), rfl, Cell6.accepted, Cell6.box_valid,
      Cell6.time_mem, Cell6.speed_le⟩
  | 0, 7 => ⟨Cell7.sample, Cell7.certificate, Cell7.sample_accepted,
      (by decide +kernel), rfl, Cell7.accepted, Cell7.box_valid,
      Cell7.time_mem, Cell7.speed_le⟩
  | 1, 0 => ⟨Cell8.sample, Cell8.certificate, Cell8.sample_accepted,
      (by decide +kernel), rfl, Cell8.accepted, Cell8.box_valid,
      Cell8.time_mem, Cell8.speed_le⟩
  | 1, 1 => ⟨Cell9.sample, Cell9.certificate, Cell9.sample_accepted,
      (by decide +kernel), rfl, Cell9.accepted, Cell9.box_valid,
      Cell9.time_mem, Cell9.speed_le⟩
  | 1, 2 => ⟨Cell10.sample, Cell10.certificate, Cell10.sample_accepted,
      (by decide +kernel), rfl, Cell10.accepted, Cell10.box_valid,
      Cell10.time_mem, Cell10.speed_le⟩
  | 1, 3 => ⟨Cell11.sample, Cell11.certificate, Cell11.sample_accepted,
      (by decide +kernel), rfl, Cell11.accepted, Cell11.box_valid,
      Cell11.time_mem, Cell11.speed_le⟩
  | 1, 4 => ⟨Cell12.sample, Cell12.certificate, Cell12.sample_accepted,
      (by decide +kernel), rfl, Cell12.accepted, Cell12.box_valid,
      Cell12.time_mem, Cell12.speed_le⟩
  | 1, 5 => ⟨Cell13.sample, Cell13.certificate, Cell13.sample_accepted,
      (by decide +kernel), rfl, Cell13.accepted, Cell13.box_valid,
      Cell13.time_mem, Cell13.speed_le⟩
  | 1, 6 => ⟨Cell14.sample, Cell14.certificate, Cell14.sample_accepted,
      (by decide +kernel), rfl, Cell14.accepted, Cell14.box_valid,
      Cell14.time_mem, Cell14.speed_le⟩
  | 1, 7 => ⟨Cell15.sample, Cell15.certificate, Cell15.sample_accepted,
      (by decide +kernel), rfl, Cell15.accepted, Cell15.box_valid,
      Cell15.time_mem, Cell15.speed_le⟩
  | 2, 0 => ⟨Cell16.sample, Cell16.certificate, Cell16.sample_accepted,
      (by decide +kernel), rfl, Cell16.accepted, Cell16.box_valid,
      Cell16.time_mem, Cell16.speed_le⟩
  | 2, 1 => ⟨Cell17.sample, Cell17.certificate, Cell17.sample_accepted,
      (by decide +kernel), rfl, Cell17.accepted, Cell17.box_valid,
      Cell17.time_mem, Cell17.speed_le⟩
  | 2, 2 => ⟨Cell18.sample, Cell18.certificate, Cell18.sample_accepted,
      (by decide +kernel), rfl, Cell18.accepted, Cell18.box_valid,
      Cell18.time_mem, Cell18.speed_le⟩
  | 2, 3 => ⟨Cell19.sample, Cell19.certificate, Cell19.sample_accepted,
      (by decide +kernel), rfl, Cell19.accepted, Cell19.box_valid,
      Cell19.time_mem, Cell19.speed_le⟩
  | 2, 4 => ⟨Cell20.sample, Cell20.certificate, Cell20.sample_accepted,
      (by decide +kernel), rfl, Cell20.accepted, Cell20.box_valid,
      Cell20.time_mem, Cell20.speed_le⟩
  | 2, 5 => ⟨Cell21.sample, Cell21.certificate, Cell21.sample_accepted,
      (by decide +kernel), rfl, Cell21.accepted, Cell21.box_valid,
      Cell21.time_mem, Cell21.speed_le⟩
  | 2, 6 => ⟨Cell22.sample, Cell22.certificate, Cell22.sample_accepted,
      (by decide +kernel), rfl, Cell22.accepted, Cell22.box_valid,
      Cell22.time_mem, Cell22.speed_le⟩
  | 2, 7 => ⟨Cell23.sample, Cell23.certificate, Cell23.sample_accepted,
      (by decide +kernel), rfl, Cell23.accepted, Cell23.box_valid,
      Cell23.time_mem, Cell23.speed_le⟩
  | 3, 0 => ⟨Cell24.sample, Cell24.certificate, Cell24.sample_accepted,
      (by decide +kernel), rfl, Cell24.accepted, Cell24.box_valid,
      Cell24.time_mem, Cell24.speed_le⟩
  | 3, 1 => ⟨Cell25.sample, Cell25.certificate, Cell25.sample_accepted,
      (by decide +kernel), rfl, Cell25.accepted, Cell25.box_valid,
      Cell25.time_mem, Cell25.speed_le⟩
  | 3, 2 => ⟨Cell26.sample, Cell26.certificate, Cell26.sample_accepted,
      (by decide +kernel), rfl, Cell26.accepted, Cell26.box_valid,
      Cell26.time_mem, Cell26.speed_le⟩
  | 3, 3 => ⟨Cell27.sample, Cell27.certificate, Cell27.sample_accepted,
      (by decide +kernel), rfl, Cell27.accepted, Cell27.box_valid,
      Cell27.time_mem, Cell27.speed_le⟩
  | 3, 4 => ⟨Cell28.sample, Cell28.certificate, Cell28.sample_accepted,
      (by decide +kernel), rfl, Cell28.accepted, Cell28.box_valid,
      Cell28.time_mem, Cell28.speed_le⟩
  | 3, 5 => ⟨Cell29.sample, Cell29.certificate, Cell29.sample_accepted,
      (by decide +kernel), rfl, Cell29.accepted, Cell29.box_valid,
      Cell29.time_mem, Cell29.speed_le⟩
  | 3, 6 => ⟨Cell30.sample, Cell30.certificate, Cell30.sample_accepted,
      (by decide +kernel), rfl, Cell30.accepted, Cell30.box_valid,
      Cell30.time_mem, Cell30.speed_le⟩
  | 3, 7 => ⟨Cell31.sample, Cell31.certificate, Cell31.sample_accepted,
      (by decide +kernel), rfl, Cell31.accepted, Cell31.box_valid,
      Cell31.time_mem, Cell31.speed_le⟩
  | 4, 0 => ⟨Cell32.sample, Cell32.certificate, Cell32.sample_accepted,
      (by decide +kernel), rfl, Cell32.accepted, Cell32.box_valid,
      Cell32.time_mem, Cell32.speed_le⟩
  | 4, 1 => ⟨Cell33.sample, Cell33.certificate, Cell33.sample_accepted,
      (by decide +kernel), rfl, Cell33.accepted, Cell33.box_valid,
      Cell33.time_mem, Cell33.speed_le⟩
  | 4, 2 => ⟨Cell34.sample, Cell34.certificate, Cell34.sample_accepted,
      (by decide +kernel), rfl, Cell34.accepted, Cell34.box_valid,
      Cell34.time_mem, Cell34.speed_le⟩
  | 4, 3 => ⟨Cell35.sample, Cell35.certificate, Cell35.sample_accepted,
      (by decide +kernel), rfl, Cell35.accepted, Cell35.box_valid,
      Cell35.time_mem, Cell35.speed_le⟩
  | 4, 4 => ⟨Cell36.sample, Cell36.certificate, Cell36.sample_accepted,
      (by decide +kernel), rfl, Cell36.accepted, Cell36.box_valid,
      Cell36.time_mem, Cell36.speed_le⟩
  | 4, 5 => ⟨Cell37.sample, Cell37.certificate, Cell37.sample_accepted,
      (by decide +kernel), rfl, Cell37.accepted, Cell37.box_valid,
      Cell37.time_mem, Cell37.speed_le⟩
  | 4, 6 => ⟨Cell38.sample, Cell38.certificate, Cell38.sample_accepted,
      (by decide +kernel), rfl, Cell38.accepted, Cell38.box_valid,
      Cell38.time_mem, Cell38.speed_le⟩
  | 4, 7 => ⟨Cell39.sample, Cell39.certificate, Cell39.sample_accepted,
      (by decide +kernel), rfl, Cell39.accepted, Cell39.box_valid,
      Cell39.time_mem, Cell39.speed_le⟩
  | 5, 0 => ⟨Cell40.sample, Cell40.certificate, Cell40.sample_accepted,
      (by decide +kernel), rfl, Cell40.accepted, Cell40.box_valid,
      Cell40.time_mem, Cell40.speed_le⟩
  | 5, 1 => ⟨Cell41.sample, Cell41.certificate, Cell41.sample_accepted,
      (by decide +kernel), rfl, Cell41.accepted, Cell41.box_valid,
      Cell41.time_mem, Cell41.speed_le⟩
  | 5, 2 => ⟨Cell42.sample, Cell42.certificate, Cell42.sample_accepted,
      (by decide +kernel), rfl, Cell42.accepted, Cell42.box_valid,
      Cell42.time_mem, Cell42.speed_le⟩
  | 5, 3 => ⟨Cell43.sample, Cell43.certificate, Cell43.sample_accepted,
      (by decide +kernel), rfl, Cell43.accepted, Cell43.box_valid,
      Cell43.time_mem, Cell43.speed_le⟩
  | 5, 4 => ⟨Cell44.sample, Cell44.certificate, Cell44.sample_accepted,
      (by decide +kernel), rfl, Cell44.accepted, Cell44.box_valid,
      Cell44.time_mem, Cell44.speed_le⟩
  | 5, 5 => ⟨Cell45.sample, Cell45.certificate, Cell45.sample_accepted,
      (by decide +kernel), rfl, Cell45.accepted, Cell45.box_valid,
      Cell45.time_mem, Cell45.speed_le⟩
  | 5, 6 => ⟨Cell46.sample, Cell46.certificate, Cell46.sample_accepted,
      (by decide +kernel), rfl, Cell46.accepted, Cell46.box_valid,
      Cell46.time_mem, Cell46.speed_le⟩
  | 5, 7 => ⟨Cell47.sample, Cell47.certificate, Cell47.sample_accepted,
      (by decide +kernel), rfl, Cell47.accepted, Cell47.box_valid,
      Cell47.time_mem, Cell47.speed_le⟩
  | 6, 0 => ⟨Cell48.sample, Cell48.certificate, Cell48.sample_accepted,
      (by decide +kernel), rfl, Cell48.accepted, Cell48.box_valid,
      Cell48.time_mem, Cell48.speed_le⟩
  | 6, 1 => ⟨Cell49.sample, Cell49.certificate, Cell49.sample_accepted,
      (by decide +kernel), rfl, Cell49.accepted, Cell49.box_valid,
      Cell49.time_mem, Cell49.speed_le⟩
  | 6, 2 => ⟨Cell50.sample, Cell50.certificate, Cell50.sample_accepted,
      (by decide +kernel), rfl, Cell50.accepted, Cell50.box_valid,
      Cell50.time_mem, Cell50.speed_le⟩
  | 6, 3 => ⟨Cell51.sample, Cell51.certificate, Cell51.sample_accepted,
      (by decide +kernel), rfl, Cell51.accepted, Cell51.box_valid,
      Cell51.time_mem, Cell51.speed_le⟩
  | 6, 4 => ⟨Cell52.sample, Cell52.certificate, Cell52.sample_accepted,
      (by decide +kernel), rfl, Cell52.accepted, Cell52.box_valid,
      Cell52.time_mem, Cell52.speed_le⟩
  | 6, 5 => ⟨Cell53.sample, Cell53.certificate, Cell53.sample_accepted,
      (by decide +kernel), rfl, Cell53.accepted, Cell53.box_valid,
      Cell53.time_mem, Cell53.speed_le⟩
  | 6, 6 => ⟨Cell54.sample, Cell54.certificate, Cell54.sample_accepted,
      (by decide +kernel), rfl, Cell54.accepted, Cell54.box_valid,
      Cell54.time_mem, Cell54.speed_le⟩
  | 6, 7 => ⟨Cell55.sample, Cell55.certificate, Cell55.sample_accepted,
      (by decide +kernel), rfl, Cell55.accepted, Cell55.box_valid,
      Cell55.time_mem, Cell55.speed_le⟩
  | 7, 0 => ⟨Cell56.sample, Cell56.certificate, Cell56.sample_accepted,
      (by decide +kernel), rfl, Cell56.accepted, Cell56.box_valid,
      Cell56.time_mem, Cell56.speed_le⟩
  | 7, 1 => ⟨Cell57.sample, Cell57.certificate, Cell57.sample_accepted,
      (by decide +kernel), rfl, Cell57.accepted, Cell57.box_valid,
      Cell57.time_mem, Cell57.speed_le⟩
  | 7, 2 => ⟨Cell58.sample, Cell58.certificate, Cell58.sample_accepted,
      (by decide +kernel), rfl, Cell58.accepted, Cell58.box_valid,
      Cell58.time_mem, Cell58.speed_le⟩
  | 7, 3 => ⟨Cell59.sample, Cell59.certificate, Cell59.sample_accepted,
      (by decide +kernel), rfl, Cell59.accepted, Cell59.box_valid,
      Cell59.time_mem, Cell59.speed_le⟩
  | 7, 4 => ⟨Cell60.sample, Cell60.certificate, Cell60.sample_accepted,
      (by decide +kernel), rfl, Cell60.accepted, Cell60.box_valid,
      Cell60.time_mem, Cell60.speed_le⟩
  | 7, 5 => ⟨Cell61.sample, Cell61.certificate, Cell61.sample_accepted,
      (by decide +kernel), rfl, Cell61.accepted, Cell61.box_valid,
      Cell61.time_mem, Cell61.speed_le⟩
  | 7, 6 => ⟨Cell62.sample, Cell62.certificate, Cell62.sample_accepted,
      (by decide +kernel), rfl, Cell62.accepted, Cell62.box_valid,
      Cell62.time_mem, Cell62.speed_le⟩
  | 7, 7 => ⟨Cell63.sample, Cell63.certificate, Cell63.sample_accepted,
      (by decide +kernel), rfl, Cell63.accepted, Cell63.box_valid,
      Cell63.time_mem, Cell63.speed_le⟩

def certificates (k : SourceGrid.Index grid) : EventCellData.Certificate :=
  (verified (k 0) (k 1)).certificate

theorem accepted (k : SourceGrid.Index grid) : (certificates k).check grid = true :=
  (verified (k 0) (k 1)).accepted

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem covering_accepted : EventImage.coveringCheck 5 grid
    (fun k => (certificates k).result) = true := by decide +kernel

end ABCFlow.M0EventCells
