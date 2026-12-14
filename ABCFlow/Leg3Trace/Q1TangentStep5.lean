/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState6
import ABCFlow.Leg3Data.Q1TangentState5
import ABCFlow.Leg3Trace.Q1Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-533194997427 : ℚ) / 1152921504606846976, (-437707279619 : ℚ) / 1152921504606846976⟩, ⟨(-1737891063423 : ℚ) / 1152921504606846976, (-845521485069 : ℚ) / 576460752303423488⟩, ⟨(213507024069 : ℚ) / 288230376151711744, (987194457837 : ℚ) / 1152921504606846976⟩], ![⟨(-365024345282057 : ℚ) / 1152921504606846976, (-351441549386365 : ℚ) / 1152921504606846976⟩, ⟨(-25341528142293 : ℚ) / 288230376151711744, (-13697222684419 : ℚ) / 288230376151711744⟩, ⟨(-47782639429741 : ℚ) / 576460752303423488, (-73880427650699 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg3Trace.Q1.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
