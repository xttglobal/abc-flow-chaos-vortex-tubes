/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState107
import ABCFlow.Leg6Data.Q3TangentState106
import ABCFlow.Leg6Trace.Q3Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-36115480062075 : ℚ) / 288230376151711744, (-61603243201383 : ℚ) / 576460752303423488⟩, ⟨(31521317234245 : ℚ) / 1152921504606846976, (25146027639261 : ℚ) / 576460752303423488⟩, ⟨(-142347479475251 : ℚ) / 1152921504606846976, (-129664312593255 : ℚ) / 1152921504606846976⟩], ![⟨(253220553734175 : ℚ) / 576460752303423488, (601883998776913 : ℚ) / 1152921504606846976⟩, ⟨(-1211189659400427 : ℚ) / 1152921504606846976, (-1163306858649839 : ℚ) / 1152921504606846976⟩, ⟨(-393047759504219 : ℚ) / 1152921504606846976, (-34723939099981 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.Leg6Trace.Q3.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
