/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState69
import ABCFlow.Leg8Data.Q3TangentState68
import ABCFlow.Leg8Trace.Q3Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(435642027436301 : ℚ) / 1152921504606846976, (62084967231231 : ℚ) / 144115188075855872⟩, ⟨(-479590865111743 : ℚ) / 1152921504606846976, (-421913095808779 : ℚ) / 1152921504606846976⟩, ⟨(227859695878283 : ℚ) / 1152921504606846976, (294878663135783 : ℚ) / 1152921504606846976⟩], ![⟨(1046095795846109 : ℚ) / 576460752303423488, (2439304715716505 : ℚ) / 1152921504606846976⟩, ⟨(-1352668069749627 : ℚ) / 576460752303423488, (-2360131297859943 : ℚ) / 1152921504606846976⟩, ⟨(1549966342252645 : ℚ) / 1152921504606846976, (943018615041907 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg8Trace.Q3.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
