/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState7
import ABCFlow.Leg8Data.Q1TangentState6
import ABCFlow.Leg8Trace.Q1Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-539501196723 : ℚ) / 1152921504606846976, (-194342311777 : ℚ) / 576460752303423488⟩, ⟨(-2078754470163 : ℚ) / 1152921504606846976, (-986752499311 : ℚ) / 576460752303423488⟩, ⟨(293813985143 : ℚ) / 288230376151711744, (10172434217 : ℚ) / 9007199254740992⟩], ![⟨(-43921654262355 : ℚ) / 144115188075855872, (-166421997012289 : ℚ) / 576460752303423488⟩, ⟨(-70781746970489 : ℚ) / 576460752303423488, (-97813736954669 : ℚ) / 1152921504606846976⟩, ⟨(-120651058594727 : ℚ) / 1152921504606846976, (-24011929076943 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg8Trace.Q1.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
