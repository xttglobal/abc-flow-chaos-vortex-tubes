/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState123
import ABCFlow.Leg6Data.Q1TangentState122
import ABCFlow.Leg6Trace.Q1Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(-1036073670311181 : ℚ) / 1152921504606846976, (-247190937073049 : ℚ) / 288230376151711744⟩, ⟨(875456037361419 : ℚ) / 1152921504606846976, (931913342925707 : ℚ) / 1152921504606846976⟩, ⟨(-193349825526811 : ℚ) / 288230376151711744, (-743081370594343 : ℚ) / 1152921504606846976⟩], ![⟨(2171788895759037 : ℚ) / 576460752303423488, (4562464558769257 : ℚ) / 1152921504606846976⟩, ⟨(-4844180250758493 : ℚ) / 1152921504606846976, (-2295805385557207 : ℚ) / 576460752303423488⟩, ⟨(1771935142591599 : ℚ) / 576460752303423488, (472287852707187 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg6Trace.Q1.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
