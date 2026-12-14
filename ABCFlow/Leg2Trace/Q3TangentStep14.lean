/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState15
import ABCFlow.Leg2Data.Q3TangentState14
import ABCFlow.Leg2Trace.Q3Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(467211079127 : ℚ) / 576460752303423488, (1133547524245 : ℚ) / 1152921504606846976⟩, ⟨(-722715326041 : ℚ) / 1152921504606846976, (-295871589223 : ℚ) / 576460752303423488⟩, ⟨(94956036571 : ℚ) / 72057594037927936, (1625303537875 : ℚ) / 1152921504606846976⟩], ![⟨(-166001175176933 : ℚ) / 1152921504606846976, (-72191410211617 : ℚ) / 576460752303423488⟩, ⟨(-188764691014429 : ℚ) / 576460752303423488, (-350895649415287 : ℚ) / 1152921504606846976⟩, ⟨(-10736717734485 : ℚ) / 36028797018963968, (-157834224346719 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg2Trace.Q3.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
