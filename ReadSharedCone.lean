/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import SharedConeCell
import ReadConeCell

/-! Exact pooled-data reader. No generated declarations, hashes as equality,
unchecked indices or inferred whole-grid completeness. -/

set_option autoImplicit false
namespace ABCFlow.SharedConeCore.Reader
open Lean FastConeStep
open FastConeStep.Reader (Read fields fixed integer rational interval box vector boxes frame
  tables tableDimensions reference fieldBox)

/-- Local name avoids resolving the surrounding namespace's ABC vector field. -/
private def field {α : Type} (j : Json) (key : String) (read : Json → Read α) : Read α :=
  FastConeStep.Reader.field j key read

def stateCore (j : Json) : Read StateCore := do
  fields j ["center", "linearFrame", "quadraticFrame", "remainderFrame"]
  return {
    center := ← field j "center" vector
    linearFrame := ← field j "linearFrame" (frame 2)
    quadraticFrame := ← field j "quadraticFrame" (frame 3)
    remainderFrame := ← field j "remainderFrame" (frame 3) }

def stateResidual (j : Json) : Read StateResidual := do
  fields j ["parameters", "remainderBox", "tangentBox"]
  return {
    parameters := ← field j "parameters" (fixed 2 interval)
    remainderBox := ← field j "remainderBox" box
    tangentBox := ← field j "tangentBox" (boxes 2) }

def coreData (j : Json) : Read CoreData := do
  fields j ["order", "trigOrder", "time", "initialBox", "positionOutput", "positionTube",
    "winding", "reflect", "centerError", "derivativeOutput", "derivativeTube",
    "hessianOutput", "hessianTube", "inverse"]
  return {
    order := ← field j "order" Json.getNat?
    trigOrder := ← field j "trigOrder" Json.getNat?
    time := ← field j "time" rational
    initialBox := ← field j "initialBox" box
    positionOutput := ← field j "positionOutput" box
    positionTube := ← field j "positionTube" box
    winding := ← field j "winding" (fixed 3 integer)
    reflect := ← field j "reflect" (fixed 3 Json.getBool?)
    centerError := ← field j "centerError" box
    derivativeOutput := ← field j "derivativeOutput" (boxes 8)
    derivativeTube := ← field j "derivativeTube" (boxes 8)
    hessianOutput := ← field j "hessianOutput" (boxes 3)
    hessianTube := ← field j "hessianTube" (boxes 3)
    inverse := ← field j "inverse" (frame 3) }

def core (bundles : Array PackedTables) (j : Json) : Read StepCore := do
  fields j ["initial", "final", "tables", "data"]
  let t ← field j "tables" (reference bundles)
  let data ← field j "data" coreData
  tableDimensions t data.order
  return {
    initial := ← field j "initial" stateCore
    final := ← field j "final" stateCore
    tables := t
    data := data }

def boundedIndex (n : ℕ) (j : Json) : Read (Fin n) := do
  let i ← j.getNat?
  if h : i < n then return ⟨i, h⟩ else throw "reference outside pool"

def entry (n : ℕ) (residuals : Array StateResidual) (j : Json) : Read (Entry n) := do
  fields j ["core", "initial", "final", "tube", "tangentTube"]
  return {
    core := ← field j "core" (boundedIndex n)
    residual := {
      initial := ← field j "initial" (reference residuals)
      final := ← field j "final" (reference residuals)
      tube := ← field j "tube" box
      tangentTube := ← field j "tangentTube" (boxes 2) } }

def singleton {n : ℕ} (entries : Array (Entry n)) (j : Json) : Read (Entry n) := do
  return (← fixed 1 (reference entries) j) 0

def branches {n : ℕ} (entries : Array (Entry n)) (j : Json) : Read (Branches n) := do
  fields j ["Prefix", "Full", "Nominal", "Local", "Narrow"]
  let rows ← field j "Prefix" Json.getArr?
  if rows.isEmpty then throw "empty prefix"
  return {
    before := (← rows.mapM (reference entries)).toList
    full := ← field j "Full" (singleton entries)
    nominal := ← field j "Nominal" (singleton entries)
    localization := ← field j "Local" (singleton entries)
    narrow := ← field j "Narrow" (singleton entries) }

structure ParsedCell (n : ℕ) where
  leg : Fin 9
  grid : Fin 2 → ℕ
  index : SourceGrid.Index grid
  candidate : Cell n

def cell {n : ℕ} (entries : Array (Entry n)) (j : Json) : Read (ParsedCell n) := do
  fields j ["identity", "anchor", "branches", "event"]
  let identity ← j.getObjVal? "identity"
  fields identity ["leg", "grid", "cell"]
  let e ← field identity "leg" (boundedIndex 9)
  let grid ← field identity "grid" (fixed 2 Json.getNat?)
  let index ← field identity "cell" (fixed 2 Json.getNat?)
  if hi : ∀ i, index i < grid i then
    let event ← j.getObjVal? "event"
    fields event ["fullField", "narrowField", "nominalBox", "tilt", "error"]
    let candidate : Cell n := {
      anchor := ← field j "anchor" (fixed 2 rational)
      traces := ← field j "branches" (branches entries)
      fullField := ← field event "fullField" fieldBox
      narrowField := ← field event "narrowField" fieldBox
      nominalBox := ← field event "nominalBox" box
      tilt := ← field event "tilt" (fixed 2 rational)
      error := ← field event "error" rational }
    return ⟨e, grid, fun i => ⟨index i, hi i⟩, candidate⟩
  else throw "cell outside grid"

structure ParsedBatch where
  cores : Array StepCore
  cells : Array (ParsedCell cores.size)

def ParsedBatch.pool (p : ParsedBatch) : Fin p.cores.size → StepCore := fun i => p.cores[i]

def ParsedCell.identity {n : ℕ} (p : ParsedCell n) : List ℕ :=
  [p.leg.val, p.grid 0, p.grid 1, (p.index 0).val, (p.index 1).val]

def batch (j : Json) : Read ParsedBatch := do
  fields j ["format", "scale", "tables", "cores", "residuals", "entries", "cells"]
  if (← field j "format" Json.getStr?) != "abc-cone-shared-v1" then throw "unknown format"
  if (← field j "scale" integer) != (scale : ℤ) then throw "unsupported scale"
  let bundles ← (← field j "tables" Json.getArr?).mapM tables
  let cores ← (← field j "cores" Json.getArr?).mapM (core bundles)
  let residuals ← (← field j "residuals" Json.getArr?).mapM stateResidual
  let entries ← (← field j "entries" Json.getArr?).mapM (entry cores.size residuals)
  let cells ← (← field j "cells" Json.getArr?).mapM (cell entries)
  if cells.isEmpty then throw "empty batch"
  let mut seen : List (List ℕ) := []
  for c in cells do
    if c.identity ∈ seen then throw "duplicate cell identity"
    seen := c.identity :: seen
  return ⟨cores, cells⟩

def ParsedBatch.cellsCheck (p : ParsedBatch) : Bool :=
  decide (∀ i : Fin p.cells.size,
    (p.cells[i]).candidate.check p.pool (p.cells[i]).leg (p.cells[i]).grid (p.cells[i]).index = true)

def ParsedBatch.check (p : ParsedBatch) : Bool := poolCheck p.pool && p.cellsCheck

theorem ParsedBatch.encloses (p : ParsedBatch) (i : Fin p.cells.size)
    (B : SectionLegWindow (p.cells[i]).leg) (h : p.check = true)
    (hleft : B.window.left = ((recordedWindow (p.cells[i]).leg).left : ℝ))
    (hright : B.window.right = ((recordedWindow (p.cells[i]).leg).right : ℝ))
    (hlevel : B.window.level = sectionLevel (recordedWindow (p.cells[i]).leg).winding) :
    ConeSecants.Encloses B.mapDerivative (SourceGrid.cell (p.cells[i]).grid (p.cells[i]).index)
      (ConeHullCertificate.recorded (p.cells[i]).leg) := by
  change (poolCheck p.pool && p.cellsCheck) = true at h
  simp only [Bool.and_eq_true] at h
  have hc : ∀ k : Fin p.cells.size,
      (p.cells[k]).candidate.check p.pool (p.cells[k]).leg (p.cells[k]).grid (p.cells[k]).index = true :=
    of_decide_eq_true h.2
  exact (p.cells[i]).candidate.encloses p.pool h.1 _ B _ _ (hc i) hleft hright hlevel


end ABCFlow.SharedConeCore.Reader
