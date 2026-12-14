/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState47
import ABCFlow.Leg6Data.Q2TangentState46
import ABCFlow.Leg6Trace.Q2Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(7455349511651 : ℚ) / 1152921504606846976, (590236590909 : ℚ) / 72057594037927936⟩, ⟨(-24687687660909 : ℚ) / 1152921504606846976, (-23705336855009 : ℚ) / 1152921504606846976⟩, ⟨(14000207019179 : ℚ) / 1152921504606846976, (7959709852521 : ℚ) / 576460752303423488⟩], ![⟨(79171722364669 : ℚ) / 576460752303423488, (169572710137953 : ℚ) / 1152921504606846976⟩, ⟨(-1733492953803 : ℚ) / 144115188075855872, (32984298030925 : ℚ) / 1152921504606846976⟩, ⟨(495326050964719 : ℚ) / 1152921504606846976, (64233616588653 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg6Trace.Q2.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
