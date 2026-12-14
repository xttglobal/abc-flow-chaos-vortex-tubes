/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState13
import ABCFlow.Leg8Data.Q0TangentState12
import ABCFlow.Leg8Trace.Q0Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(312772995239 : ℚ) / 576460752303423488, (422459168299 : ℚ) / 576460752303423488⟩, ⟨(-35593122553 : ℚ) / 36028797018963968, (-480741337557 : ℚ) / 576460752303423488⟩, ⟨(194561730827 : ℚ) / 144115188075855872, (408793104939 : ℚ) / 288230376151711744⟩], ![⟨(-210681705586569 : ℚ) / 1152921504606846976, (-92815828759207 : ℚ) / 576460752303423488⟩, ⟨(-162304822408357 : ℚ) / 576460752303423488, (-296963529420149 : ℚ) / 1152921504606846976⟩, ⟨(-288963238684749 : ℚ) / 1152921504606846976, (-260391957883795 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg8Trace.Q0.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
