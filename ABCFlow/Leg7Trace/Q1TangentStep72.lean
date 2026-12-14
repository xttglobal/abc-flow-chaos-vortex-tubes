/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState73
import ABCFlow.Leg7Data.Q1TangentState72
import ABCFlow.Leg7Trace.Q1Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(320961898895785 : ℚ) / 1152921504606846976, (184504613195829 : ℚ) / 576460752303423488⟩, ⟨(-361632000985921 : ℚ) / 1152921504606846976, (-316883465237755 : ℚ) / 1152921504606846976⟩, ⟨(65582450031759 : ℚ) / 1152921504606846976, (125451354991731 : ℚ) / 1152921504606846976⟩], ![⟨(736748535490787 : ℚ) / 576460752303423488, (1757368009436743 : ℚ) / 1152921504606846976⟩, ⟨(-2050015907656503 : ℚ) / 1152921504606846976, (-882522567908145 : ℚ) / 576460752303423488⟩, ⟨(802815301036885 : ℚ) / 1152921504606846976, (554000740644789 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg7Trace.Q1.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
