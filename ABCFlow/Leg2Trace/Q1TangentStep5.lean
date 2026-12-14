/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState6
import ABCFlow.Leg2Data.Q1TangentState5
import ABCFlow.Leg2Trace.Q1Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-143095831199 : ℚ) / 288230376151711744, (-469833822005 : ℚ) / 1152921504606846976⟩, ⟨(-933444825107 : ℚ) / 576460752303423488, (-1816512695187 : ℚ) / 1152921504606846976⟩, ⟨(917572532801 : ℚ) / 1152921504606846976, (1060659580671 : ℚ) / 1152921504606846976⟩], ![⟨(-11408217373277 : ℚ) / 36028797018963968, (-175736731606287 : ℚ) / 576460752303423488⟩, ⟨(-50746418788761 : ℚ) / 576460752303423488, (-54916314380119 : ℚ) / 1152921504606846976⟩, ⟨(-95488627929643 : ℚ) / 1152921504606846976, (-36906100834665 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg2Trace.Q1.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
