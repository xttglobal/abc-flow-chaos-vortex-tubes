/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState126
import ABCFlow.Leg4Data.Q1TangentState125
import ABCFlow.Leg4Trace.Q1Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(392658397018929 : ℚ) / 1152921504606846976, (465561932210381 : ℚ) / 1152921504606846976⟩, ⟨(252506181844845 : ℚ) / 1152921504606846976, (164128082349531 : ℚ) / 576460752303423488⟩, ⟨(-554368734705275 : ℚ) / 1152921504606846976, (-241113630702149 : ℚ) / 576460752303423488⟩], ![⟨(1595070888605257 : ℚ) / 1152921504606846976, (960742964453517 : ℚ) / 576460752303423488⟩, ⟨(1109760851174279 : ℚ) / 1152921504606846976, (1441586776863151 : ℚ) / 1152921504606846976⟩, ⟨(-2275310158561953 : ℚ) / 1152921504606846976, (-1934155559420049 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg4Trace.Q1.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
