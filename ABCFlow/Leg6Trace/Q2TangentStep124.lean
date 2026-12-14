/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState125
import ABCFlow.Leg6Data.Q2TangentState124
import ABCFlow.Leg6Trace.Q2Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(-1009236619895889 : ℚ) / 1152921504606846976, (-240352688578001 : ℚ) / 288230376151711744⟩, ⟨(881941512276989 : ℚ) / 1152921504606846976, (917491723485791 : ℚ) / 1152921504606846976⟩, ⟨(-184393013242975 : ℚ) / 288230376151711744, (-170615301253993 : ℚ) / 288230376151711744⟩], ![⟨(64943992241437 : ℚ) / 18014398509481984, (4421900362807137 : ℚ) / 1152921504606846976⟩, ⟨(-4746223247429361 : ℚ) / 1152921504606846976, (-4521696295032817 : ℚ) / 1152921504606846976⟩, ⟨(3488834982845929 : ℚ) / 1152921504606846976, (3689002328876091 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg6Trace.Q2.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
