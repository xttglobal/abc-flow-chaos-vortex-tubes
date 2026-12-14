/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState172
import ABCFlow.Leg6Data.Q0TangentState171
import ABCFlow.Leg6Trace.Q0Step171

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step171 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step171
  inputBox := box171
  outputBox := box172
  tubeBox := ![![⟨(-51244944968767 : ℚ) / 1152921504606846976, (-9921341275875 : ℚ) / 576460752303423488⟩, ⟨(216136664155639 : ℚ) / 576460752303423488, (64273425277337 : ℚ) / 144115188075855872⟩, ⟨(520971726680123 : ℚ) / 1152921504606846976, (597277226461879 : ℚ) / 1152921504606846976⟩], ![⟨(264811184178355 : ℚ) / 1152921504606846976, (175305616551695 : ℚ) / 576460752303423488⟩, ⟨(-167385629442229 : ℚ) / 144115188075855872, (-550814234447461 : ℚ) / 576460752303423488⟩, ⟨(-22407013405583 : ℚ) / 18014398509481984, (-1231940580848179 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step171_accepted : step171.check = true := by
  apply step171.check_of_parts ABCFlow.Leg6Trace.Q0.step171_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
