/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState63
import ABCFlow.Leg3Data.Q1TangentState62
import ABCFlow.Leg3Trace.Q1Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(300658272834115 : ℚ) / 576460752303423488, (306486072631173 : ℚ) / 576460752303423488⟩, ⟨(-72048888005189 : ℚ) / 144115188075855872, (-279268599229505 : ℚ) / 576460752303423488⟩, ⟨(228042743267923 : ℚ) / 576460752303423488, (234424025001979 : ℚ) / 576460752303423488⟩], ![⟨(3710205085913317 : ℚ) / 1152921504606846976, (1894912169374543 : ℚ) / 576460752303423488⟩, ⟨(-3970434890971421 : ℚ) / 1152921504606846976, (-3864926577210811 : ℚ) / 1152921504606846976⟩, ⟨(3045664492826355 : ℚ) / 1152921504606846976, (3135000354632385 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg3Trace.Q1.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
