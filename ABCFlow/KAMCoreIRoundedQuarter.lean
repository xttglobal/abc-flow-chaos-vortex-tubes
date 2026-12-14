/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIQuarterBounds
import Mathlib.Data.Rat.Floor

/-! Interval semantics of the actual nonlinear quarter reconstruction.
The inverse Hessian and cubic retain all ordered mixed terms. Squaring the
same quarter map gives the original-section source jets at physical time4t.
No event-time return is identified with a fixed-time ambient derivative. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM.CoreIRoundedQuarter
open ScaledFlowJointInterval CoreIQuarterTensor

abbrev Context := CoreIQuarterBounds.Context

/-- Outward rounding keeps every arithmetic gate at a fixed denominator. -/
def roundInterval (I : RationalInterval) : RationalInterval :=
  ⟨(⌊I.lo * (2^60 : ℚ)⌋ : ℚ) / (2^60 : ℚ),
    (⌈I.hi * (2^60 : ℚ)⌉ : ℚ) / (2^60 : ℚ)⟩

theorem round_included (I : RationalInterval) : I.Included (roundInterval I) := by
  constructor
  · exact (div_le_iff₀ (by norm_num : (0:ℚ) < 2^60)).mpr (Int.floor_le _)
  · exact (le_div_iff₀ (by norm_num : (0:ℚ) < 2^60)).mpr (Int.le_ceil _)

def roundBox (U : Box) : Box := fun i => roundInterval (U i)

theorem round_mem {U : Box} {u : Space} (hu : Mem U u) : Mem (roundBox U) u :=
  fun i => RationalInterval.mem_of_included (round_included _) (hu i)

def add (U V : Box) : Box := roundBox (ScaledFlowJointInterval.add U V)

theorem add_mem {U V : Box} {u v : Space} (hu : Mem U u) (hv : Mem V v) :
    Mem (add U V) (u+v) := round_mem (ScaledFlowJointInterval.add_mem hu hv)

def neg (U : Box) : Box := fun i => (U i).neg
def reflect (r : Bool) (U : Box) : Box :=
  if r then ![(U 0).neg,U 1,(U 2).neg] else ![(U 0).neg,(U 1).neg,U 2]

theorem neg_mem {U : Box} {u : Space} (hu : Mem U u) : Mem (neg U) (-u) :=
  fun i => RationalInterval.neg_mem (hu i)

theorem reflect_mem (r : Bool) {U : Box} {u : Space} (hu : Mem U u) :
    Mem (reflect r U) (quarterReversorLinear r u) := by
  intro i
  cases r <;> fin_cases i
  · exact RationalInterval.neg_mem (hu 0)
  · exact RationalInterval.neg_mem (hu 1)
  · exact hu 2
  · exact RationalInterval.neg_mem (hu 0)
  · exact hu 1
  · exact RationalInterval.neg_mem (hu 2)

def forward (C : Context) (U : Box) : Box := roundBox (linear C.A U)
def backward (C : Context) (U : Box) : Box := roundBox (linear C.B U)
def hessian (C : Context) (U V : Box) : Box := roundBox (quadratic C.H U V)
def cubic (C : Context) (W U V : Box) : Box := roundBox (CoreIQuarterTensor.cubic C.K W U V)

def inverseH (C : Context) (U V : Box) : Box :=
  neg (backward C (hessian C (backward C U) (backward C V)))

def inverseK (C : Context) (W U V : Box) : Box :=
  neg (backward C
    (add (add (add (cubic C (backward C W) (backward C U) (backward C V))
      (hessian C (inverseH C W U) (backward C V)))
      (hessian C (backward C U) (inverseH C W V)))
      (hessian C (backward C W) (inverseH C U V))))

def quarterA (C : Context) (U : Box) : Box :=
  reflect false (backward C (reflect true (forward C U)))

def quarterH (C : Context) (U V : Box) : Box :=
  reflect false (add (inverseH C (reflect true (forward C U)) (reflect true (forward C V)))
    (backward C (reflect true (hessian C U V))))

def quarterK (C : Context) (W U V : Box) : Box :=
  reflect false (add (add (add (add
    (inverseK C (reflect true (forward C W)) (reflect true (forward C U)) (reflect true (forward C V)))
    (inverseH C (reflect true (hessian C W U)) (reflect true (forward C V))))
    (inverseH C (reflect true (forward C U)) (reflect true (hessian C W V))))
    (inverseH C (reflect true (forward C W)) (reflect true (hessian C U V))))
    (backward C (reflect true (cubic C W U V))))

def fullA (C : Context) (U : Box) : Box := quarterA C (quarterA C U)
def fullH (C : Context) (U V : Box) : Box :=
  add (quarterH C (quarterA C U) (quarterA C V)) (quarterA C (quarterH C U V))
def fullK (C : Context) (W U V : Box) : Box :=
  add (add (add (add (quarterK C (quarterA C W) (quarterA C U) (quarterA C V))
    (quarterH C (quarterH C W U) (quarterA C V)))
    (quarterH C (quarterA C U) (quarterH C W V)))
    (quarterH C (quarterA C W) (quarterH C U V)))
    (quarterA C (quarterK C W U V))

variable {C : Context} {t : ℝ} {x : Space} (hC : C.Valid t x)
include hC

theorem forward_mem {U : Box} {u : Space} (hu : Mem U u) :
    Mem (forward C U) (CoreIQuarterHigher.forward t x u) := round_mem (linear_mem hC.forward hu)

theorem backward_mem {U : Box} {u : Space} (hu : Mem U u) :
    Mem (backward C U) (CoreIQuarterHigher.backward t x u) := round_mem (linear_mem hC.backward hu)

theorem hessian_mem {U V : Box} {u v : Space} (hu : Mem U u) (hv : Mem V v) :
    Mem (hessian C U V) (CoreIQuarterHigher.hessian t x u v) :=
  round_mem (quadratic_mem hC.hessian hu hv)

theorem cubic_mem {W U V : Box} {w u v : Space} (hw : Mem W w) (hu : Mem U u) (hv : Mem V v) :
    Mem (cubic C W U V) (CoreIQuarterHigher.cubic t x w u v) :=
  round_mem (CoreIQuarterTensor.cubic_mem hC.cubic hw hu hv)

theorem inverseH_mem {U V : Box} {u v : Space} (hu : Mem U u) (hv : Mem V v) :
    Mem (inverseH C U V) (CoreIQuarterHigher.inverseH t x u v) :=
  neg_mem (backward_mem hC (hessian_mem hC (backward_mem hC hu) (backward_mem hC hv)))

theorem inverseK_mem {W U V : Box} {w u v : Space} (hw : Mem W w) (hu : Mem U u) (hv : Mem V v) :
    Mem (inverseK C W U V) (CoreIQuarterHigher.inverseK t x w u v) :=
  neg_mem (backward_mem hC (add_mem (add_mem (add_mem
    (cubic_mem hC (backward_mem hC hw) (backward_mem hC hu) (backward_mem hC hv))
    (hessian_mem hC (inverseH_mem hC hw hu) (backward_mem hC hv)))
    (hessian_mem hC (backward_mem hC hu) (inverseH_mem hC hw hv)))
    (hessian_mem hC (backward_mem hC hw) (inverseH_mem hC hu hv))))

theorem quarterA_mem {U : Box} {u : Space} (hu : Mem U u) :
    Mem (quarterA C U) (CoreIQuarterHigher.quarterA t x u) :=
  reflect_mem false (backward_mem hC (reflect_mem true (forward_mem hC hu)))

theorem quarterH_mem {U V : Box} {u v : Space} (hu : Mem U u) (hv : Mem V v) :
    Mem (quarterH C U V) (CoreIQuarterHigher.quarterH t x u v) :=
  reflect_mem false (add_mem
    (inverseH_mem hC (reflect_mem true (forward_mem hC hu)) (reflect_mem true (forward_mem hC hv)))
    (backward_mem hC (reflect_mem true (hessian_mem hC hu hv))))

theorem quarterK_mem {W U V : Box} {w u v : Space} (hw : Mem W w) (hu : Mem U u) (hv : Mem V v) :
    Mem (quarterK C W U V) (CoreIQuarterHigher.quarterK t x w u v) :=
  reflect_mem false (add_mem (add_mem (add_mem (add_mem
    (inverseK_mem hC (reflect_mem true (forward_mem hC hw)) (reflect_mem true (forward_mem hC hu))
      (reflect_mem true (forward_mem hC hv)))
    (inverseH_mem hC (reflect_mem true (hessian_mem hC hw hu)) (reflect_mem true (forward_mem hC hv))))
    (inverseH_mem hC (reflect_mem true (forward_mem hC hu)) (reflect_mem true (hessian_mem hC hw hv))))
    (inverseH_mem hC (reflect_mem true (forward_mem hC hw)) (reflect_mem true (hessian_mem hC hu hv))))
    (backward_mem hC (reflect_mem true (cubic_mem hC hw hu hv))))

theorem fullA_mem {U : Box} {u : Space} (hu : Mem U u) :
    Mem (fullA C U) (CoreIQuarterHigher.fullA t x u) := quarterA_mem hC (quarterA_mem hC hu)

theorem fullH_mem {U V : Box} {u v : Space} (hu : Mem U u) (hv : Mem V v) :
    Mem (fullH C U V) (CoreIQuarterHigher.fullH t x u v) :=
  add_mem (quarterH_mem hC (quarterA_mem hC hu) (quarterA_mem hC hv))
    (quarterA_mem hC (quarterH_mem hC hu hv))

theorem fullK_mem {W U V : Box} {w u v : Space} (hw : Mem W w) (hu : Mem U u) (hv : Mem V v) :
    Mem (fullK C W U V) (CoreIQuarterHigher.fullK t x w u v) :=
  add_mem (add_mem (add_mem (add_mem
    (quarterK_mem hC (quarterA_mem hC hw) (quarterA_mem hC hu) (quarterA_mem hC hv))
    (quarterH_mem hC (quarterH_mem hC hw hu) (quarterA_mem hC hv)))
    (quarterH_mem hC (quarterA_mem hC hu) (quarterH_mem hC hw hv)))
    (quarterH_mem hC (quarterA_mem hC hw) (quarterH_mem hC hu hv)))
    (quarterA_mem hC (quarterK_mem hC hw hu hv))

omit hC in
theorem source_mem (b t : ℝ) (hC : C.Valid t (chart .i ![0,b]))
    (hx : scaledFlow t (chart .i ![0,b]) 0 = 0)
    (hz : scaledFlow t (chart .i ![0,b]) 2 = 1/2)
    {W U V : Box} {w u v : Plane}
    (hw : Mem W (sectionLinear .i w)) (hu : Mem U (sectionLinear .i u)) (hv : Mem V (sectionLinear .i v)) :
    Mem (fullA C U) (ReturnEventJet.source1 .i (4*t) ![0,b] u) ∧
    Mem (fullH C U V) (ReturnEventJet.source2 .i (4*t) ![0,b] u v) ∧
    Mem (fullK C W U V) (ReturnEventJet.source3 .i (4*t) ![0,b] w u v) := by
  rw [CoreIQuarterHigher.source_first b t hx hz,
    CoreIQuarterHigher.source_second b t hx hz, CoreIQuarterHigher.source_third b t hx hz]
  exact ⟨fullA_mem hC hu, fullH_mem hC hu hv, fullK_mem hC hw hu hv⟩

end ABCFlow.KAM.CoreIRoundedQuarter

