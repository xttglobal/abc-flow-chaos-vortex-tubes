/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState77
import ABCFlow.Leg8Data.Q1TangentState76
import ABCFlow.Leg8Trace.Q1Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(46468718819771 : ℚ) / 288230376151711744, (206296679664053 : ℚ) / 1152921504606846976⟩, ⟨(-58286364907053 : ℚ) / 288230376151711744, (-111597273309017 : ℚ) / 576460752303423488⟩, ⟨(-17538318414487 : ℚ) / 144115188075855872, (-102052173375029 : ℚ) / 1152921504606846976⟩], ![⟨(677810414536507 : ℚ) / 1152921504606846976, (99450460771295 : ℚ) / 144115188075855872⟩, ⟨(-1128263374770515 : ℚ) / 1152921504606846976, (-259296018227593 : ℚ) / 288230376151711744⟩, ⟨(-91512399810393 : ℚ) / 576460752303423488, (-13429519933503 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg8Trace.Q1.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
