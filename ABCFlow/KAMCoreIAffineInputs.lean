/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIAffineInit

import ABCFlow.KAMCoreITightQuarter

import ABCFlow.KAMCoreIEventActual

set_option autoImplicit false

set_option maxRecDepth 65536

set_option maxHeartbeats 4000000

noncomputable section

namespace ABCFlow.KAM.CoreIAffine

open CoreIQuarterTensor

def actualInput (b t : ℝ) : Fin dimension → ℝ := ![CoreIQuarterHigher.forward t (chart .i ![0,b]) (axis 0) 0,
  CoreIQuarterHigher.forward t (chart .i ![0,b]) (axis 0) 1,
  CoreIQuarterHigher.forward t (chart .i ![0,b]) (axis 0) 2,
  CoreIQuarterHigher.forward t (chart .i ![0,b]) (axis 1) 0,
  CoreIQuarterHigher.forward t (chart .i ![0,b]) (axis 1) 1,
  CoreIQuarterHigher.forward t (chart .i ![0,b]) (axis 1) 2,
  CoreIQuarterHigher.forward t (chart .i ![0,b]) (axis 2) 0,
  CoreIQuarterHigher.forward t (chart .i ![0,b]) (axis 2) 1,
  CoreIQuarterHigher.forward t (chart .i ![0,b]) (axis 2) 2,
  CoreIQuarterHigher.hessian t (chart .i ![0,b]) (axis 0) (axis 0) 0,
  CoreIQuarterHigher.hessian t (chart .i ![0,b]) (axis 0) (axis 0) 1,
  CoreIQuarterHigher.hessian t (chart .i ![0,b]) (axis 0) (axis 0) 2,
  CoreIQuarterHigher.hessian t (chart .i ![0,b]) (axis 0) (axis 1) 0,
  CoreIQuarterHigher.hessian t (chart .i ![0,b]) (axis 0) (axis 1) 1,
  CoreIQuarterHigher.hessian t (chart .i ![0,b]) (axis 0) (axis 1) 2,
  CoreIQuarterHigher.hessian t (chart .i ![0,b]) (axis 0) (axis 2) 0,
  CoreIQuarterHigher.hessian t (chart .i ![0,b]) (axis 0) (axis 2) 1,
  CoreIQuarterHigher.hessian t (chart .i ![0,b]) (axis 0) (axis 2) 2,
  CoreIQuarterHigher.hessian t (chart .i ![0,b]) (axis 1) (axis 1) 0,
  CoreIQuarterHigher.hessian t (chart .i ![0,b]) (axis 1) (axis 1) 1,
  CoreIQuarterHigher.hessian t (chart .i ![0,b]) (axis 1) (axis 1) 2,
  CoreIQuarterHigher.hessian t (chart .i ![0,b]) (axis 1) (axis 2) 0,
  CoreIQuarterHigher.hessian t (chart .i ![0,b]) (axis 1) (axis 2) 1,
  CoreIQuarterHigher.hessian t (chart .i ![0,b]) (axis 1) (axis 2) 2,
  CoreIQuarterHigher.hessian t (chart .i ![0,b]) (axis 2) (axis 2) 0,
  CoreIQuarterHigher.hessian t (chart .i ![0,b]) (axis 2) (axis 2) 1,
  CoreIQuarterHigher.hessian t (chart .i ![0,b]) (axis 2) (axis 2) 2,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 0) (axis 0) (axis 0) 0,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 0) (axis 0) (axis 0) 1,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 0) (axis 0) (axis 0) 2,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 0) (axis 0) (axis 1) 0,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 0) (axis 0) (axis 1) 1,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 0) (axis 0) (axis 1) 2,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 0) (axis 0) (axis 2) 0,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 0) (axis 0) (axis 2) 1,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 0) (axis 0) (axis 2) 2,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 0) (axis 1) (axis 1) 0,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 0) (axis 1) (axis 1) 1,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 0) (axis 1) (axis 1) 2,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 0) (axis 1) (axis 2) 0,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 0) (axis 1) (axis 2) 1,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 0) (axis 1) (axis 2) 2,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 0) (axis 2) (axis 2) 0,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 0) (axis 2) (axis 2) 1,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 0) (axis 2) (axis 2) 2,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 1) (axis 1) (axis 1) 0,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 1) (axis 1) (axis 1) 1,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 1) (axis 1) (axis 1) 2,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 1) (axis 1) (axis 2) 0,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 1) (axis 1) (axis 2) 1,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 1) (axis 1) (axis 2) 2,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 1) (axis 2) (axis 2) 0,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 1) (axis 2) (axis 2) 1,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 1) (axis 2) (axis 2) 2,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 2) (axis 2) (axis 2) 0,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 2) (axis 2) (axis 2) 1,
  CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis 2) (axis 2) (axis 2) 2,
  Real.sin ((Real.pi • chart .i ![0,b]) 2),
  Real.pi,
  Real.sin ((Real.pi • chart .i ![0,b]) 0),
  Real.cos ((Real.pi • chart .i ![0,b]) 2),
  Real.cos ((Real.pi • chart .i ![0,b]) 0)]

def originalInputBox : Fin dimension → RationalInterval := ![CoreITightQuarter.A 0 0,
  CoreITightQuarter.A 0 1,
  CoreITightQuarter.A 0 2,
  CoreITightQuarter.A 1 0,
  CoreITightQuarter.A 1 1,
  CoreITightQuarter.A 1 2,
  CoreITightQuarter.A 2 0,
  CoreITightQuarter.A 2 1,
  CoreITightQuarter.A 2 2,
  CoreITightQuarter.H 0 0 0,
  CoreITightQuarter.H 0 0 1,
  CoreITightQuarter.H 0 0 2,
  CoreITightQuarter.H 0 1 0,
  CoreITightQuarter.H 0 1 1,
  CoreITightQuarter.H 0 1 2,
  CoreITightQuarter.H 0 2 0,
  CoreITightQuarter.H 0 2 1,
  CoreITightQuarter.H 0 2 2,
  CoreITightQuarter.H 1 1 0,
  CoreITightQuarter.H 1 1 1,
  CoreITightQuarter.H 1 1 2,
  CoreITightQuarter.H 1 2 0,
  CoreITightQuarter.H 1 2 1,
  CoreITightQuarter.H 1 2 2,
  CoreITightQuarter.H 2 2 0,
  CoreITightQuarter.H 2 2 1,
  CoreITightQuarter.H 2 2 2,
  CoreITightQuarter.K 0 0 0 0,
  CoreITightQuarter.K 0 0 0 1,
  CoreITightQuarter.K 0 0 0 2,
  CoreITightQuarter.K 0 0 1 0,
  CoreITightQuarter.K 0 0 1 1,
  CoreITightQuarter.K 0 0 1 2,
  CoreITightQuarter.K 0 0 2 0,
  CoreITightQuarter.K 0 0 2 1,
  CoreITightQuarter.K 0 0 2 2,
  CoreITightQuarter.K 0 1 1 0,
  CoreITightQuarter.K 0 1 1 1,
  CoreITightQuarter.K 0 1 1 2,
  CoreITightQuarter.K 0 1 2 0,
  CoreITightQuarter.K 0 1 2 1,
  CoreITightQuarter.K 0 1 2 2,
  CoreITightQuarter.K 0 2 2 0,
  CoreITightQuarter.K 0 2 2 1,
  CoreITightQuarter.K 0 2 2 2,
  CoreITightQuarter.K 1 1 1 0,
  CoreITightQuarter.K 1 1 1 1,
  CoreITightQuarter.K 1 1 1 2,
  CoreITightQuarter.K 1 1 2 0,
  CoreITightQuarter.K 1 1 2 1,
  CoreITightQuarter.K 1 1 2 2,
  CoreITightQuarter.K 1 2 2 0,
  CoreITightQuarter.K 1 2 2 1,
  CoreITightQuarter.K 1 2 2 2,
  CoreITightQuarter.K 2 2 2 0,
  CoreITightQuarter.K 2 2 2 1,
  CoreITightQuarter.K 2 2 2 2,
  CoreINumerator.E.sine 2,
  TrigInterval.piBounds,
  CoreINumerator.E.sine 0,
  CoreINumerator.E.cosine 2,
  CoreINumerator.E.cosine 0]

def seedBox (i : Fin dimension) : RationalInterval := ⟨seedCenter i-seedRadius i,seedCenter i+seedRadius i⟩

theorem original_input_mem {b t : ℝ} (hit : CoreIQuarterModel.Hit b t) (i : Fin dimension) :
    actualInput b t i ∈ originalInputBox i := by
  fin_cases i

  · exact CoreITightQuarter.A_mem hit 0 0

  · exact CoreITightQuarter.A_mem hit 0 1

  · exact CoreITightQuarter.A_mem hit 0 2

  · exact CoreITightQuarter.A_mem hit 1 0

  · exact CoreITightQuarter.A_mem hit 1 1

  · exact CoreITightQuarter.A_mem hit 1 2

  · exact CoreITightQuarter.A_mem hit 2 0

  · exact CoreITightQuarter.A_mem hit 2 1

  · exact CoreITightQuarter.A_mem hit 2 2

  · exact CoreITightQuarter.H_mem hit 0 0 0

  · exact CoreITightQuarter.H_mem hit 0 0 1

  · exact CoreITightQuarter.H_mem hit 0 0 2

  · exact CoreITightQuarter.H_mem hit 0 1 0

  · exact CoreITightQuarter.H_mem hit 0 1 1

  · exact CoreITightQuarter.H_mem hit 0 1 2

  · exact CoreITightQuarter.H_mem hit 0 2 0

  · exact CoreITightQuarter.H_mem hit 0 2 1

  · exact CoreITightQuarter.H_mem hit 0 2 2

  · exact CoreITightQuarter.H_mem hit 1 1 0

  · exact CoreITightQuarter.H_mem hit 1 1 1

  · exact CoreITightQuarter.H_mem hit 1 1 2

  · exact CoreITightQuarter.H_mem hit 1 2 0

  · exact CoreITightQuarter.H_mem hit 1 2 1

  · exact CoreITightQuarter.H_mem hit 1 2 2

  · exact CoreITightQuarter.H_mem hit 2 2 0

  · exact CoreITightQuarter.H_mem hit 2 2 1

  · exact CoreITightQuarter.H_mem hit 2 2 2

  · exact CoreITightQuarter.K_mem hit 0 0 0 0

  · exact CoreITightQuarter.K_mem hit 0 0 0 1

  · exact CoreITightQuarter.K_mem hit 0 0 0 2

  · exact CoreITightQuarter.K_mem hit 0 0 1 0

  · exact CoreITightQuarter.K_mem hit 0 0 1 1

  · exact CoreITightQuarter.K_mem hit 0 0 1 2

  · exact CoreITightQuarter.K_mem hit 0 0 2 0

  · exact CoreITightQuarter.K_mem hit 0 0 2 1

  · exact CoreITightQuarter.K_mem hit 0 0 2 2

  · exact CoreITightQuarter.K_mem hit 0 1 1 0

  · exact CoreITightQuarter.K_mem hit 0 1 1 1

  · exact CoreITightQuarter.K_mem hit 0 1 1 2

  · exact CoreITightQuarter.K_mem hit 0 1 2 0

  · exact CoreITightQuarter.K_mem hit 0 1 2 1

  · exact CoreITightQuarter.K_mem hit 0 1 2 2

  · exact CoreITightQuarter.K_mem hit 0 2 2 0

  · exact CoreITightQuarter.K_mem hit 0 2 2 1

  · exact CoreITightQuarter.K_mem hit 0 2 2 2

  · exact CoreITightQuarter.K_mem hit 1 1 1 0

  · exact CoreITightQuarter.K_mem hit 1 1 1 1

  · exact CoreITightQuarter.K_mem hit 1 1 1 2

  · exact CoreITightQuarter.K_mem hit 1 1 2 0

  · exact CoreITightQuarter.K_mem hit 1 1 2 1

  · exact CoreITightQuarter.K_mem hit 1 1 2 2

  · exact CoreITightQuarter.K_mem hit 1 2 2 0

  · exact CoreITightQuarter.K_mem hit 1 2 2 1

  · exact CoreITightQuarter.K_mem hit 1 2 2 2

  · exact CoreITightQuarter.K_mem hit 2 2 2 0

  · exact CoreITightQuarter.K_mem hit 2 2 2 1

  · exact CoreITightQuarter.K_mem hit 2 2 2 2

  · exact (CoreIEventActual.event_context_valid hit.1).sine_mem 2

  · exact TrigInterval.pi_mem

  · exact (CoreIEventActual.event_context_valid hit.1).sine_mem 0

  · exact (CoreIEventActual.event_context_valid hit.1).cosine_mem 2

  · exact (CoreIEventActual.event_context_valid hit.1).cosine_mem 0

theorem original_input_included (i : Fin dimension) :
    (originalInputBox i).Included (seedBox i) := by
  fin_cases i <;> decide +kernel

theorem actual_input_bounds {b t : ℝ} (hit : CoreIQuarterModel.Hit b t) :
    InputBounds (actualInput b t) := by
  intro i
  have h := RationalInterval.mem_of_included (original_input_included i) (original_input_mem hit i)
  change (((seedCenter i-seedRadius i : ℚ) : ℝ) ≤ actualInput b t i) ∧
    actualInput b t i ≤ ((seedCenter i+seedRadius i : ℚ) : ℝ) at h
  push_cast at h
  exact abs_le.mpr ⟨by linarith [h.1],by linarith [h.2]⟩

end ABCFlow.KAM.CoreIAffine

