/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState33
import ABCFlow.Leg2Data.Q3TangentState32
import ABCFlow.Leg2Trace.Q3Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(10986568944377 : ℚ) / 1152921504606846976, (6319715538119 : ℚ) / 576460752303423488⟩, ⟨(-37754082897 : ℚ) / 9007199254740992, (-3871963518717 : ℚ) / 1152921504606846976⟩, ⟨(2090666664327 : ℚ) / 288230376151711744, (9408405861183 : ℚ) / 1152921504606846976⟩], ![⟨(31997181458379 : ℚ) / 1152921504606846976, (43279906277457 : ℚ) / 1152921504606846976⟩, ⟨(-783512203571405 : ℚ) / 1152921504606846976, (-48208729225149 : ℚ) / 72057594037927936⟩, ⟨(-691516576132967 : ℚ) / 1152921504606846976, (-688635133928109 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg2Trace.Q3.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
