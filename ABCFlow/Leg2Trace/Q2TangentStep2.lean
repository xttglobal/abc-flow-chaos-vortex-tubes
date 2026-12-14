/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState3
import ABCFlow.Leg2Trace.Q2TangentStep1
import ABCFlow.Leg2Trace.Q2Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-363078922413 : ℚ) / 576460752303423488, (-347207532045 : ℚ) / 576460752303423488⟩, ⟨(-1854343103789 : ℚ) / 1152921504606846976, (-1767789266639 : ℚ) / 1152921504606846976⟩, ⟨(208595526503 : ℚ) / 576460752303423488, (628726990839 : ℚ) / 1152921504606846976⟩], ![⟨(-1480328571061 : ℚ) / 4503599627370496, (-188466700193229 : ℚ) / 576460752303423488⟩, ⟨(18737174357559 : ℚ) / 576460752303423488, (86061756917891 : ℚ) / 1152921504606846976⟩, ⟨(-9803148956169 : ℚ) / 288230376151711744, (-3149288172979 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg2Trace.Q2.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
