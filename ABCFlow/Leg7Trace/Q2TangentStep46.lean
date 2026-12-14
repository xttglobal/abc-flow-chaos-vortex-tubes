/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState47
import ABCFlow.Leg7Data.Q2TangentState46
import ABCFlow.Leg7Trace.Q2Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(91909006457073 : ℚ) / 1152921504606846976, (107674988502331 : ℚ) / 1152921504606846976⟩, ⟨(-73702115228473 : ℚ) / 1152921504606846976, (-61251745502467 : ℚ) / 1152921504606846976⟩, ⟨(63491176453725 : ℚ) / 1152921504606846976, (75014877294025 : ℚ) / 1152921504606846976⟩], ![⟨(462813492465263 : ℚ) / 1152921504606846976, (274250188771603 : ℚ) / 576460752303423488⟩, ⟨(-63651113474685 : ℚ) / 72057594037927936, (-487049463404449 : ℚ) / 576460752303423488⟩, ⟨(-131658313116243 : ℚ) / 576460752303423488, (-83264848782669 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg7Trace.Q2.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
