/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState18
import ABCFlow.Leg7Data.Q2TangentState17
import ABCFlow.Leg7Trace.Q2Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(839333101943 : ℚ) / 576460752303423488, (964744035707 : ℚ) / 576460752303423488⟩, ⟨(-127471633353 : ℚ) / 288230376151711744, (-105775944333 : ℚ) / 288230376151711744⟩, ⟨(2017573652583 : ℚ) / 1152921504606846976, (2196732586901 : ℚ) / 1152921504606846976⟩], ![⟨(-111640772792901 : ℚ) / 1152921504606846976, (-95786233402581 : ℚ) / 1152921504606846976⟩, ⟨(-465961622616253 : ℚ) / 1152921504606846976, (-27285275866511 : ℚ) / 72057594037927936⟩, ⟨(-27485110308677 : ℚ) / 72057594037927936, (-411039198061487 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg7Trace.Q2.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
