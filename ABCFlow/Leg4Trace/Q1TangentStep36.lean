/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState37
import ABCFlow.Leg4Data.Q1TangentState36
import ABCFlow.Leg4Trace.Q1Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(17050344758755 : ℚ) / 1152921504606846976, (2469963126089 : ℚ) / 144115188075855872⟩, ⟨(-9739153461625 : ℚ) / 1152921504606846976, (-994996663833 : ℚ) / 144115188075855872⟩, ⟨(12051269690317 : ℚ) / 1152921504606846976, (6901819390407 : ℚ) / 576460752303423488⟩], ![⟨(32730567102813 : ℚ) / 576460752303423488, (81022170443431 : ℚ) / 1152921504606846976⟩, ⟨(-786624457347997 : ℚ) / 1152921504606846976, (-784292909375079 : ℚ) / 1152921504606846976⟩, ⟨(-668467588297313 : ℚ) / 1152921504606846976, (-81102814832357 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.Leg4Trace.Q1.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
