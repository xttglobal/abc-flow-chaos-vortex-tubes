/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import FastConeCell
import Lean.Data.Json

/-! Strict exact-data reader.
No generated Lean declarations, numeric rounding, missing-entry defaults or
caller-supplied target hull. The generic soundness boundary is PackedCell.check.
-/

set_option autoImplicit false
namespace ABCFlow.FastConeStep.Reader
open Lean

abbrev Read (α : Type) := Except String α

def fields (j : Json) (keys : List String) : Read Unit := do
  let obj ← j.getObj?
  if obj.toList.length != keys.length then throw "unexpected object fields"
  for key in keys do
    let _ ← j.getObjVal? key

def field {α : Type} (j : Json) (key : String) (read : Json → Read α) : Read α := do
  read (← j.getObjVal? key)

def fixed {α : Type} (n : ℕ) (read : Json → Read α) (j : Json) : Read (Fin n → α) := do
  let a ← j.getArr?
  if a.size != n then throw s!"expected {n} entries"
  let values ← a.mapM read
  if h : values.size = n then
    return fun i => values[i.val]'(by omega)
  else throw "decoded dimension mismatch"

def integer (j : Json) : Read ℤ := do
  let s ← j.getStr?
  match s.toInt? with
  | none => throw "invalid decimal integer"
  | some n =>
    if toString n != s then throw "noncanonical integer"
    return n

def rational (j : Json) : Read ℚ := do
  let a ← fixed 2 integer j
  if a 1 ≤ 0 then throw "denominator must be positive"
  let q := mkRat (a 0) (a 1).toNat
  if q.num != a 0 || (q.den : ℤ) != a 1 then throw "noncanonical rational"
  return q

def interval (j : Json) : Read RationalInterval := do
  let a ← fixed 2 rational j
  if a 1 < a 0 then throw "reversed interval"
  return ⟨a 0, a 1⟩

def scaledInterval (j : Json) : Read ScaledInterval := do
  let a ← fixed 2 integer j
  if a 1 < a 0 then throw "reversed scaled interval"
  return ⟨a 0, a 1⟩

def box : Json → Read JetChecker.Box := fixed 3 interval
def vector : Json → Read RationalVector := fixed 3 rational
def boxes (n : ℕ) : Json → Read (Fin n → JetChecker.Box) := fixed n box
def frame (n : ℕ) : Json → Read (Fin n → RationalVector) := fixed n vector

def state (j : Json) : Read QuadraticTangentState := do
  fields j ["center", "linearFrame", "quadraticFrame", "parameters",
    "remainderFrame", "remainderBox", "tangentBox"]
  let position : QuadraticDoubleton := {
    center := ← field j "center" vector
    linearFrame := ← field j "linearFrame" (frame 2)
    quadraticFrame := ← field j "quadraticFrame" (frame 3)
    parameters := ← field j "parameters" (fixed 2 interval)
    remainderFrame := ← field j "remainderFrame" (frame 3)
    remainderBox := ← field j "remainderBox" box }
  return ⟨position, ← field j "tangentBox" (boxes 2)⟩

def table (j : Json) : Read (Array ScaledJetChecker.Box) := do
  (← j.getArr?).mapM (fixed 3 scaledInterval)

def tables (j : Json) : Read PackedTables := do
  fields j ["sin", "cos", "variationSin", "variationCos", "hessianSin", "hessianCos"]
  return {
    sin := ← field j "sin" table
    cos := ← field j "cos" table
    variationSin := ← field j "variationSin" (fixed 8 table)
    variationCos := ← field j "variationCos" (fixed 8 table)
    hessianSin := ← field j "hessianSin" (fixed 3 table)
    hessianCos := ← field j "hessianCos" (fixed 3 table) }

def tableDimensions (t : PackedTables) (order : ℕ) : Read Unit := do
  if t.sin.size != order + 1 || t.cos.size != order + 1 then
    throw "incomplete position table"
  for i in List.finRange 8 do
    if (t.variationSin i).size != order + 1 || (t.variationCos i).size != order + 1 then
      throw "incomplete variation table"
  for i in List.finRange 3 do
    if (t.hessianSin i).size != order + 1 || (t.hessianCos i).size != order + 1 then
      throw "incomplete Hessian table"

def stepData (j : Json) : Read StepData := do
  fields j ["order", "trigOrder", "time", "initialBox", "positionOutput", "positionTube",
    "winding", "reflect", "centerError", "derivativeOutput", "derivativeTube",
    "hessianOutput", "hessianTube", "inverse", "tube", "tangentTube"]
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
    inverse := ← field j "inverse" (frame 3)
    tube := ← field j "tube" box
    tangentTube := ← field j "tangentTube" (boxes 2) }

def reference {α : Type} (pool : Array α) (j : Json) : Read α := do
  let i ← j.getNat?
  match pool[i]? with
  | some v => return v
  | none => throw s!"reference {i} outside pool"

def step (states : Array QuadraticTangentState) (bundles : Array PackedTables)
    (j : Json) : Read PackedStep := do
  fields j ["initial", "final", "tables", "data"]
  let initial ← field j "initial" (reference states)
  let final ← field j "final" (reference states)
  let t ← field j "tables" (reference bundles)
  let data ← field j "data" stepData
  tableDimensions t data.order
  return ⟨initial, final, t, data⟩

def singleton (steps : Array PackedStep) (j : Json) : Read PackedStep := do
  return (← fixed 1 (reference steps) j) 0

def branches (steps : Array PackedStep) (j : Json) : Read PackedBranches := do
  fields j ["Prefix", "Full", "Nominal", "Local", "Narrow"]
  let beforeRows ← field j "Prefix" Json.getArr?
  if beforeRows.isEmpty then throw "empty prefix"
  return {
    before := (← beforeRows.mapM (reference steps)).toList
    full := ← field j "Full" (singleton steps)
    nominal := ← field j "Nominal" (singleton steps)
    localization := ← field j "Local" (singleton steps)
    narrow := ← field j "Narrow" (singleton steps) }

def fieldBox (j : Json) : Read LocalizedEventBounds.FieldBox := do
  fields j ["position", "fieldBox", "order", "winding", "reflect"]
  return {
    position := ← field j "position" box
    fieldBox := ← field j "fieldBox" box
    order := ← field j "order" Json.getNat?
    winding := ← field j "winding" (fixed 3 integer)
    reflect := ← field j "reflect" (fixed 3 Json.getBool?) }

def event (traces : PackedBranches) (j : Json) : Read PackedCell := do
  fields j ["fullField", "narrowField", "nominalBox", "tilt", "error"]
  return {
    traces := traces
    fullField := ← field j "fullField" fieldBox
    narrowField := ← field j "narrowField" fieldBox
    nominalBox := ← field j "nominalBox" box
    tilt := ← field j "tilt" (fixed 2 rational)
    error := ← field j "error" rational }

structure ParsedCell where
  leg : Fin 9
  grid : Fin 2 → ℕ
  index : SourceGrid.Index grid
  candidate : PackedCell

def cell (j : Json) : Read ParsedCell := do
  fields j ["format", "scale", "identity", "states", "tables", "steps", "branches", "event"]
  if (← field j "format" Json.getStr?) != "abc-cone-exact-v1" then throw "unknown format"
  if (← field j "scale" integer) != (scale : ℤ) then throw "unsupported scale"
  let identity ← j.getObjVal? "identity"
  fields identity ["leg", "grid", "cell"]
  let e ← field identity "leg" Json.getNat?
  if he : e < 9 then
    let grid ← field identity "grid" (fixed 2 Json.getNat?)
    let index ← field identity "cell" (fixed 2 Json.getNat?)
    if hi : ∀ i, index i < grid i then
      let states ← (← field j "states" Json.getArr?).mapM state
      let bundles ← (← field j "tables" Json.getArr?).mapM tables
      let steps ← (← field j "steps" Json.getArr?).mapM (step states bundles)
      let traces ← field j "branches" (branches steps)
      let candidate ← field j "event" (event traces)
      return ⟨⟨e, he⟩, grid, fun i => ⟨index i, hi i⟩, candidate⟩
    else throw "cell outside grid"
  else throw "leg outside 0..8"

def ParsedCell.check (p : ParsedCell) : Bool := p.candidate.check p.leg p.grid p.index

theorem ParsedCell.encloses (p : ParsedCell) (B : SectionLegWindow p.leg) (h : p.check = true)
    (hleft : B.window.left = ((recordedWindow p.leg).left : ℝ))
    (hright : B.window.right = ((recordedWindow p.leg).right : ℝ))
    (hlevel : B.window.level = sectionLevel (recordedWindow p.leg).winding) :
    ConeSecants.Encloses B.mapDerivative (SourceGrid.cell p.grid p.index)
      (ConeHullCertificate.recorded p.leg) :=
  p.candidate.encloses p.leg B p.grid p.index h hleft hright hlevel


end ABCFlow.FastConeStep.Reader
