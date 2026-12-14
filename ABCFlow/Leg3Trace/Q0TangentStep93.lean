/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState94
import ABCFlow.Leg3Data.Q0TangentState93
import ABCFlow.Leg3Trace.Q0Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-20889800825629 : ℚ) / 144115188075855872, (-4230607350937 : ℚ) / 36028797018963968⟩, ⟨(-950499925250331 : ℚ) / 1152921504606846976, (-863156812043595 : ℚ) / 1152921504606846976⟩, ⟨(-489401394488929 : ℚ) / 576460752303423488, (-446581284480231 : ℚ) / 576460752303423488⟩], ![⟨(-683230905711397 : ℚ) / 1152921504606846976, (-283169933798373 : ℚ) / 576460752303423488⟩, ⟨(-3860395132626767 : ℚ) / 1152921504606846976, (-1747668982495493 : ℚ) / 576460752303423488⟩, ⟨(-3823063442473883 : ℚ) / 1152921504606846976, (-1727657298959105 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg3Trace.Q0.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
