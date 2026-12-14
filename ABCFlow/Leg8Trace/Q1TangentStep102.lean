/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState103
import ABCFlow.Leg8Data.Q1TangentState102
import ABCFlow.Leg8Trace.Q1Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-96612150688535 : ℚ) / 576460752303423488, (-160329139857299 : ℚ) / 1152921504606846976⟩, ⟨(-955912441181491 : ℚ) / 1152921504606846976, (-847199284363549 : ℚ) / 1152921504606846976⟩, ⟨(-1027387734097447 : ℚ) / 1152921504606846976, (-458045098585785 : ℚ) / 576460752303423488⟩], ![⟨(-550008778320285 : ℚ) / 1152921504606846976, (-428253665519151 : ℚ) / 1152921504606846976⟩, ⟨(-3252628283938111 : ℚ) / 1152921504606846976, (-1434866790812735 : ℚ) / 576460752303423488⟩, ⟨(-1693609870076537 : ℚ) / 576460752303423488, (-1500722437169217 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg8Trace.Q1.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
