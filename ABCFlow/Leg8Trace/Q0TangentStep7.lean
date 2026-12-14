/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState8
import ABCFlow.Leg8Data.Q0TangentState7
import ABCFlow.Leg8Trace.Q0Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-390682516833 : ℚ) / 1152921504606846976, (-105653000669 : ℚ) / 576460752303423488⟩, ⟨(-988365116431 : ℚ) / 576460752303423488, (-1832530121309 : ℚ) / 1152921504606846976⟩, ⟨(317869734081 : ℚ) / 288230376151711744, (1364222097041 : ℚ) / 1152921504606846976⟩], ![⟨(-10413210579421 : ℚ) / 36028797018963968, (-155344954637263 : ℚ) / 576460752303423488⟩, ⟨(-178281393019949 : ℚ) / 1152921504606846976, (-69007409375501 : ℚ) / 576460752303423488⟩, ⟨(-147154446795407 : ℚ) / 1152921504606846976, (-120341646153457 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.Leg8Trace.Q0.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
