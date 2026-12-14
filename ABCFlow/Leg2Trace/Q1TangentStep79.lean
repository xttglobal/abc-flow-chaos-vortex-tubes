/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState80
import ABCFlow.Leg2Data.Q1TangentState79
import ABCFlow.Leg2Trace.Q1Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(3933072101037 : ℚ) / 36028797018963968, (34489928858085 : ℚ) / 288230376151711744⟩, ⟨(-107930337232061 : ℚ) / 576460752303423488, (-102101087546427 : ℚ) / 576460752303423488⟩, ⟨(-107503423431025 : ℚ) / 576460752303423488, (-183870483707119 : ℚ) / 1152921504606846976⟩], ![⟨(228286880387811 : ℚ) / 576460752303423488, (265927598980981 : ℚ) / 576460752303423488⟩, ⟨(-510685241845117 : ℚ) / 576460752303423488, (-998174982940647 : ℚ) / 1152921504606846976⟩, ⟨(-305223216529561 : ℚ) / 576460752303423488, (-233012060024257 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg2Trace.Q1.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
