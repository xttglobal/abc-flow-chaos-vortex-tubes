/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState58
import ABCFlow.Leg2Data.Q2TangentState57
import ABCFlow.Leg2Trace.Q2Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(233062733337993 : ℚ) / 576460752303423488, (521875875525577 : ℚ) / 1152921504606846976⟩, ⟨(-458534594230587 : ℚ) / 1152921504606846976, (-25185177014631 : ℚ) / 72057594037927936⟩, ⟨(357786424900131 : ℚ) / 1152921504606846976, (201195772769563 : ℚ) / 576460752303423488⟩], ![⟨(1371396012788657 : ℚ) / 576460752303423488, (1541713022638431 : ℚ) / 576460752303423488⟩, ⟨(-3144783537286477 : ℚ) / 1152921504606846976, (-351305807459717 : ℚ) / 144115188075855872⟩, ⟨(2059486826075563 : ℚ) / 1152921504606846976, (2379929448700823 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.Leg2Trace.Q2.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
