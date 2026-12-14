/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState166
import ABCFlow.Leg6Data.Q1TangentState165
import ABCFlow.Leg6Trace.Q1Step165

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step165 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step165
  inputBox := box165
  outputBox := box166
  tubeBox := ![![⟨(137197287397679 : ℚ) / 1152921504606846976, (186466654666655 : ℚ) / 1152921504606846976⟩, ⟨(239552079452347 : ℚ) / 288230376151711744, (1114118716000761 : ℚ) / 1152921504606846976⟩, ⟨(1041988232273987 : ℚ) / 1152921504606846976, (602915029667295 : ℚ) / 576460752303423488⟩], ![⟨(-123756996593875 : ℚ) / 576460752303423488, (-103694963618067 : ℚ) / 1152921504606846976⟩, ⟨(-2851420639941127 : ℚ) / 1152921504606846976, (-2425491188877531 : ℚ) / 1152921504606846976⟩, ⟨(-714947579296583 : ℚ) / 288230376151711744, (-2423186412776799 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step165_accepted : step165.check = true := by
  apply step165.check_of_parts ABCFlow.Leg6Trace.Q1.step165_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
