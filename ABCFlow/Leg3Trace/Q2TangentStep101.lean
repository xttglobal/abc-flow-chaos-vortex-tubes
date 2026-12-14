/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState102
import ABCFlow.Leg3Data.Q2TangentState101
import ABCFlow.Leg3Trace.Q2Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-183442606391887 : ℚ) / 1152921504606846976, (-158429788426369 : ℚ) / 1152921504606846976⟩, ⟨(-109725813763983 : ℚ) / 144115188075855872, (-394143070228223 : ℚ) / 576460752303423488⟩, ⟨(-936664178474405 : ℚ) / 1152921504606846976, (-846797634986933 : ℚ) / 1152921504606846976⟩], ![⟨(-163369002213575 : ℚ) / 288230376151711744, (-538918265321733 : ℚ) / 1152921504606846976⟩, ⟨(-448502963883555 : ℚ) / 144115188075855872, (-3207376582207999 : ℚ) / 1152921504606846976⟩, ⟨(-1858418781361995 : ℚ) / 576460752303423488, (-834945154771917 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg3Trace.Q2.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
