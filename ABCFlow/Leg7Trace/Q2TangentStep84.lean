/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState85
import ABCFlow.Leg7Data.Q2TangentState84
import ABCFlow.Leg7Trace.Q2Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(96774375867269 : ℚ) / 1152921504606846976, (57103149774661 : ℚ) / 576460752303423488⟩, ⟨(-378855838274913 : ℚ) / 1152921504606846976, (-338659755821249 : ℚ) / 1152921504606846976⟩, ⟨(-214893325639685 : ℚ) / 576460752303423488, (-381241331729911 : ℚ) / 1152921504606846976⟩], ![⟨(259052626005003 : ℚ) / 1152921504606846976, (166445360436807 : ℚ) / 576460752303423488⟩, ⟨(-369600256554553 : ℚ) / 288230376151711744, (-671492058487907 : ℚ) / 576460752303423488⟩, ⟨(-1339037470322743 : ℚ) / 1152921504606846976, (-573463302588731 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg7Trace.Q2.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
