/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import SharedConeBlock
import ReadSharedCone

/-! Exact fixed-leg adaptive-cover reader. A full verdict includes the common
core pool, every block's residual/event checks, and the complete coverage tree.
Flat postfix tree nodes consume a stack; leaves use bounded block IDs.
The parser does not infer coverage from metadata, block count or node count. -/

set_option autoImplicit false
namespace ABCFlow.SharedConeCore.CoverReader
open Lean FastConeStep RectangleCover
open FastConeStep.Reader (Read fields fixed integer rational interval box tables fieldBox)
open SharedConeCore.Reader (core stateResidual entry branches boundedIndex)

private def field {α : Type} (j : Json) (key : String) (read : Json → Read α) : Read α :=
  FastConeStep.Reader.field j key read

def block {n : ℕ} (entries : Array (Entry n)) (j : Json) : Read (Block n) := do
  fields j ["domain", "anchor", "branches", "event"]
  let event ← j.getObjVal? "event"
  fields event ["fullField", "narrowField", "nominalBox", "tilt", "error"]
  return {
    domain := ← field j "domain" (fixed 2 interval)
    payload := {
      anchor := ← field j "anchor" (fixed 2 rational)
      traces := ← field j "branches" (branches entries)
      fullField := ← field event "fullField" fieldBox
      narrowField := ← field event "narrowField" fieldBox
      nominalBox := ← field event "nominalBox" box
      tilt := ← field event "tilt" (fixed 2 rational)
      error := ← field event "error" rational } }

def tree (n : ℕ) (j : Json) : Read (Tree n) := do
  fields j ["nodes"]
  let nodes ← field j "nodes" Json.getArr?
  let mut stack : List (Tree n) := []
  for node in nodes do
    let kind ← field node "kind" Json.getStr?
    match kind with
    | "leaf" =>
        fields node ["kind", "block"]
        stack := Tree.leaf (← field node "block" (boundedIndex n)) :: stack
    | "split" =>
        fields node ["kind", "axis", "cut"]
        let axis ← field node "axis" (boundedIndex 2)
        let cut ← field node "cut" rational
        match stack with
        | r :: l :: rest => stack := Tree.split axis cut l r :: rest
        | _ => throw "coverage split requires two preceding subtrees"
    | _ => throw "unknown coverage node"
  match stack with
  | [t] => return t
  | _ => throw "coverage must be exactly one complete tree"

structure ParsedCover where
  leg : Fin 9
  cores : Array StepCore
  blocks : Array (Block cores.size)
  coverage : Tree blocks.size

def cover (j : Json) : Read ParsedCover := do
  fields j ["format", "scale", "leg", "tables", "cores", "residuals", "entries", "blocks", "coverage"]
  if (← field j "format" Json.getStr?) != "abc-cone-cover-v1" then throw "unknown format"
  if (← field j "scale" integer) != (scale : ℤ) then throw "unsupported scale"
  let leg ← field j "leg" (boundedIndex 9)
  let bundles ← (← field j "tables" Json.getArr?).mapM tables
  let cores ← (← field j "cores" Json.getArr?).mapM (core bundles)
  let residuals ← (← field j "residuals" Json.getArr?).mapM stateResidual
  let entries ← (← field j "entries" Json.getArr?).mapM (entry cores.size residuals)
  let blocks ← (← field j "blocks" Json.getArr?).mapM (block entries)
  let coverage ← field j "coverage" (tree blocks.size)
  return ⟨leg, cores, blocks, coverage⟩

def ParsedCover.pool (p : ParsedCover) : Fin p.cores.size → StepCore := fun i => p.cores[i]

def ParsedCover.blockPool (p : ParsedCover) : Fin p.blocks.size → Block p.cores.size :=
  fun i => p.blocks[i]

def ParsedCover.blocksCheck (p : ParsedCover) : Bool :=
  SharedConeCore.blocksCheck p.pool p.leg p.blockPool

def ParsedCover.coverageCheck (p : ParsedCover) : Bool :=
  p.coverage.check (fun i => (p.blockPool i).domain) root

def ParsedCover.check (p : ParsedCover) : Bool :=
  poolCheck p.pool && (p.blocksCheck && p.coverageCheck)

theorem ParsedCover.encloses_square (p : ParsedCover) (B : SectionLegWindow p.leg)
    (h : p.check = true)
    (hleft : B.window.left = ((recordedWindow p.leg).left : ℝ))
    (hright : B.window.right = ((recordedWindow p.leg).right : ℝ))
    (hlevel : B.window.level = sectionLevel (recordedWindow p.leg).winding) :
    ConeSecants.Encloses B.mapDerivative HSet.square (ConeHullCertificate.recorded p.leg) := by
  change (poolCheck p.pool && (p.blocksCheck && p.coverageCheck)) = true at h
  simp only [Bool.and_eq_true] at h
  exact blocks_enclose_square p.pool h.1 p.leg B p.blockPool h.2.1 p.coverage h.2.2
    hleft hright hlevel


end ABCFlow.SharedConeCore.CoverReader
