/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState6
import ABCFlow.Leg2Data.Q0TangentState5
import ABCFlow.Leg2Trace.Q0Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-71546245173 : ℚ) / 144115188075855872, (-234914135821 : ℚ) / 576460752303423488⟩, ⟨(-1866874734091 : ℚ) / 1152921504606846976, (-908246870561 : ℚ) / 576460752303423488⟩, ⟨(458816575617 : ℚ) / 576460752303423488, (1060733041023 : ℚ) / 1152921504606846976⟩], ![⟨(-182537598854417 : ℚ) / 576460752303423488, (-351488633558231 : ℚ) / 1152921504606846976⟩, ⟨(-50749101731815 : ℚ) / 576460752303423488, (-54919581728913 : ℚ) / 1152921504606846976⟩, ⟨(-95447410350575 : ℚ) / 1152921504606846976, (-73775946050715 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg2Trace.Q0.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
