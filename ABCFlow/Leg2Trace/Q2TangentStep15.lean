/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState16
import ABCFlow.Leg2Data.Q2TangentState15
import ABCFlow.Leg2Trace.Q2Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(283379848553 : ℚ) / 288230376151711744, (335128964465 : ℚ) / 288230376151711744⟩, ⟨(-608472069853 : ℚ) / 1152921504606846976, (-246589932847 : ℚ) / 576460752303423488⟩, ⟨(406312412677 : ℚ) / 288230376151711744, (875850462581 : ℚ) / 576460752303423488⟩], ![⟨(-73179308673601 : ℚ) / 576460752303423488, (-63335416606119 : ℚ) / 576460752303423488⟩, ⟨(-202142320685405 : ℚ) / 576460752303423488, (-377462558379391 : ℚ) / 1152921504606846976⟩, ⟨(-185448490994335 : ℚ) / 576460752303423488, (-343237001791861 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg2Trace.Q2.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
