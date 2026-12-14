/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import FastConeStep

/-!
Shared heavy checks with exact typed references.

A common center/frame trajectory can serve different parameter and remainder
boxes. Only the position/variation/Hessian obligations are shared. Every filled
step still checks all residual obligations, and every trace checks state links.
This module does not assert that an anchored source covers any actual cell.
-/

set_option autoImplicit false
namespace ABCFlow.SharedConeCore
open FastConeStep

structure StateCore where
  center : RationalVector
  linearFrame : Fin 2 → RationalVector
  quadraticFrame : Fin 3 → RationalVector
  remainderFrame : Fin 3 → RationalVector

structure StateResidual where
  parameters : Fin 2 → RationalInterval
  remainderBox : JetChecker.Box
  tangentBox : Fin 2 → JetChecker.Box

def StateCore.fill (c : StateCore) (r : StateResidual) : QuadraticTangentState where
  position := {
    center := c.center
    linearFrame := c.linearFrame
    quadraticFrame := c.quadraticFrame
    parameters := r.parameters
    remainderFrame := c.remainderFrame
    remainderBox := r.remainderBox }
  tangentBox := r.tangentBox

structure CoreData where
  order : ℕ
  trigOrder : ℕ
  time : ℚ
  initialBox : JetChecker.Box
  positionOutput : JetChecker.Box
  positionTube : JetChecker.Box
  winding : Fin 3 → ℤ
  reflect : Fin 3 → Bool
  centerError : JetChecker.Box
  derivativeOutput : Fin 8 → JetChecker.Box
  derivativeTube : Fin 8 → JetChecker.Box
  hessianOutput : Fin 3 → JetChecker.Box
  hessianTube : Fin 3 → JetChecker.Box
  inverse : Fin 3 → RationalVector

structure StepCore where
  initial : StateCore
  final : StateCore
  tables : PackedTables
  data : CoreData

structure CellResidual where
  initial : StateResidual
  final : StateResidual
  tube : JetChecker.Box
  tangentTube : Fin 2 → JetChecker.Box

def StepCore.fill (c : StepCore) (r : CellResidual) : PackedStep where
  initial := c.initial.fill r.initial
  final := c.final.fill r.final
  tables := c.tables
  data := {
    order := c.data.order
    trigOrder := c.data.trigOrder
    time := c.data.time
    initialBox := c.data.initialBox
    positionOutput := c.data.positionOutput
    positionTube := c.data.positionTube
    winding := c.data.winding
    reflect := c.data.reflect
    centerError := c.data.centerError
    derivativeOutput := c.data.derivativeOutput
    derivativeTube := c.data.derivativeTube
    hessianOutput := c.data.hessianOutput
    hessianTube := c.data.hessianTube
    inverse := c.data.inverse
    tube := r.tube
    tangentTube := r.tangentTube }

def zeroStateResidual : StateResidual :=
  ⟨fun _ => RationalInterval.point 0, fun _ => RationalInterval.point 0,
    fun _ _ => RationalInterval.point 0⟩

def zeroResidual : CellResidual :=
  ⟨zeroStateResidual, zeroStateResidual, fun _ => RationalInterval.point 0,
    fun _ _ => RationalInterval.point 0⟩

/-- This prototype is only a carrier for the heavy predicates. Its zero
residual boxes need not satisfy the full checker. -/
def StepCore.prototype (c : StepCore) : PackedStep := c.fill zeroResidual

def HeavyValid (p : PackedStep) : Prop :=
  let c := p.decode
  let t := p.tables.decode
  PositionValid c.position.base.position t.sin t.cos ∧
  (∀ j : Fin 8, VariationValid (c.position.base.variation j) t.sin t.cos
    (t.variationSin j) (t.variationCos j)) ∧
  (∀ j : Fin 3, HessianValid (c.position.hessian j) t.sin t.cos
    (t.variationSin (c.position.hessian j).left) (t.variationCos (c.position.hessian j).left)
    (t.variationSin (c.position.hessian j).right) (t.variationCos (c.position.hessian j).right)
    (t.hessianSin j) (t.hessianCos j))

instance (p : PackedStep) : Decidable (HeavyValid p) := by
  unfold HeavyValid
  infer_instance

def StepCore.check (c : StepCore) : Bool := decide (HeavyValid c.prototype)

/-- All dependence on the filled source and remainder boxes disappears by
reduction, including through the affine-hull and Hessian projections. -/
theorem heavy_fill (c : StepCore) (r : CellResidual) :
    HeavyValid (c.fill r) ↔ HeavyValid c.prototype := Iff.rfl

def residualCheck (c : StepCore) (r : CellResidual) : Bool :=
  decide (ResidualValid (c.fill r).decode)

theorem StepCore.packed_checked (c : StepCore) (r : CellResidual)
    (hc : c.check = true) (hr : residualCheck c r = true) :
    (c.fill r).check = true := by
  have hh : HeavyValid (c.fill r) := (heavy_fill c r).mpr (of_decide_eq_true hc)
  rcases hh with ⟨hp, hv, hq⟩
  apply decide_eq_true
  exact ⟨hp, hv, hq, of_decide_eq_true hr⟩

theorem StepCore.sound (c : StepCore) (r : CellResidual)
    (hc : c.check = true) (hr : residualCheck c r = true) :
    (c.fill r).decode.check = true :=
  (c.fill r).sound (c.packed_checked r hc hr)

/-- Each entry carries a bounded index, never a hash or unchecked default. -/
structure Entry (n : ℕ) where
  core : Fin n
  residual : CellResidual

def Entry.fill {n : ℕ} (pool : Fin n → StepCore) (e : Entry n) : PackedStep :=
  (pool e.core).fill e.residual

def poolCheck {n : ℕ} (pool : Fin n → StepCore) : Bool :=
  decide (∀ i : Fin n, (pool i).check = true)

/-- Call `poolCheck` once for the batch. Each trace then evaluates just the
links and residuals. Its accepted starting representation stays explicit. -/
def traceCheck {n : ℕ} (pool : Fin n → StepCore)
    (initial : QuadraticTangentState) : List (Entry n) → Bool
  | [] => true
  | e :: es => decide (initial = (e.fill pool).initial) &&
      (residualCheck (pool e.core) e.residual && traceCheck pool (e.fill pool).final es)

theorem trace_sound {n : ℕ} (pool : Fin n → StepCore)
    (hp : poolCheck pool = true) (initial : QuadraticTangentState)
    (es : List (Entry n)) (ht : traceCheck pool initial es = true) :
    QuadraticTangentTrace.check initial (es.map (fun e => (e.fill pool).decode)) = true := by
  have hc : ∀ i : Fin n, (pool i).check = true := of_decide_eq_true hp
  induction es generalizing initial with
  | nil => rfl
  | cons e es ih =>
    change (decide (initial = (e.fill pool).initial) &&
      (residualCheck (pool e.core) e.residual && traceCheck pool (e.fill pool).final es)) = true at ht
    simp only [Bool.and_eq_true] at ht
    exact QuadraticTangentTrace.check_cons_of_parts _ _ _
      (of_decide_eq_true ht.1)
      ((pool e.core).sound e.residual (hc e.core) ht.2.1)
      (ih (e.fill pool).final ht.2.2)


end ABCFlow.SharedConeCore
