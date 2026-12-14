/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState75
import ABCFlow.Leg2Data.Q1TangentState74
import ABCFlow.Leg2Trace.Q1Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(95134115760477 : ℚ) / 576460752303423488, (214313917829683 : ℚ) / 1152921504606846976⟩, ⟨(-221718123216169 : ℚ) / 1152921504606846976, (-203297173604009 : ℚ) / 1152921504606846976⟩, ⟨(-7695805483329 : ℚ) / 144115188075855872, (-23995015604503 : ℚ) / 1152921504606846976⟩], ![⟨(428739700977313 : ℚ) / 576460752303423488, (7933566611095 : ℚ) / 9007199254740992⟩, ⟨(-1298981355297761 : ℚ) / 1152921504606846976, (-1152622931497993 : ℚ) / 1152921504606846976⟩, ⟨(118131500256039 : ℚ) / 1152921504606846976, (158581304828503 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg2Trace.Q1.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
