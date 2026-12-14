/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState23
import ABCFlow.Leg8Data.Q2TangentState22
import ABCFlow.Leg8Trace.Q2Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(426672921105 : ℚ) / 144115188075855872, (60403329151 : ℚ) / 18014398509481984⟩, ⟨(-240443839275 : ℚ) / 576460752303423488, (-100472978033 : ℚ) / 288230376151711744⟩, ⟨(3406986321315 : ℚ) / 1152921504606846976, (468772438597 : ℚ) / 144115188075855872⟩], ![⟨(-52763919473933 : ℚ) / 1152921504606846976, (-43021848425955 : ℚ) / 1152921504606846976⟩, ⟨(-298822487737605 : ℚ) / 576460752303423488, (-284930995586127 : ℚ) / 576460752303423488⟩, ⟨(-559768273744613 : ℚ) / 1152921504606846976, (-33334551403187 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg8Trace.Q2.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
