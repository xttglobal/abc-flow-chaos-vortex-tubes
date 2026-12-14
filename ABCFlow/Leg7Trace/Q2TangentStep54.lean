/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState55
import ABCFlow.Leg7Data.Q2TangentState54
import ABCFlow.Leg7Trace.Q2Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(323163915009793 : ℚ) / 1152921504606846976, (375512494655547 : ℚ) / 1152921504606846976⟩, ⟨(-306767723076717 : ℚ) / 1152921504606846976, (-258865410252667 : ℚ) / 1152921504606846976⟩, ⟨(120448138342499 : ℚ) / 576460752303423488, (141176140691891 : ℚ) / 576460752303423488⟩], ![⟨(1709678470465665 : ℚ) / 1152921504606846976, (499701103141181 : ℚ) / 288230376151711744⟩, ⟨(-2135461533161885 : ℚ) / 1152921504606846976, (-1882543885867849 : ℚ) / 1152921504606846976⟩, ⟨(1013985389637357 : ℚ) / 1152921504606846976, (644428951984821 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg7Trace.Q2.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
