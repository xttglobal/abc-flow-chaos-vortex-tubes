/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState122
import ABCFlow.Leg2Data.Q2TangentState121
import ABCFlow.Leg2Trace.Q2Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(61025201007103 : ℚ) / 288230376151711744, (145145531739465 : ℚ) / 576460752303423488⟩, ⟨(101326842315917 : ℚ) / 1152921504606846976, (154373442670941 : ℚ) / 1152921504606846976⟩, ⟨(-373565231790389 : ℚ) / 1152921504606846976, (-330660319092325 : ℚ) / 1152921504606846976⟩], ![⟨(1152128743150563 : ℚ) / 1152921504606846976, (691096415062603 : ℚ) / 576460752303423488⟩, ⟨(580375561303195 : ℚ) / 1152921504606846976, (418521978943333 : ℚ) / 576460752303423488⟩, ⟨(-864810922796589 : ℚ) / 576460752303423488, (-1494826908434539 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg2Trace.Q2.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
