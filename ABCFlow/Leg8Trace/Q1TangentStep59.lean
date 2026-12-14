/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState60
import ABCFlow.Leg8Data.Q1TangentState59
import ABCFlow.Leg8Trace.Q1Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(646031965838357 : ℚ) / 1152921504606846976, (44145843017119 : ℚ) / 72057594037927936⟩, ⟨(-638858417067825 : ℚ) / 1152921504606846976, (-288265437424865 : ℚ) / 576460752303423488⟩, ⟨(249056605621953 : ℚ) / 576460752303423488, (272978021289011 : ℚ) / 576460752303423488⟩], ![⟨(3329477338706621 : ℚ) / 1152921504606846976, (3651650294886707 : ℚ) / 1152921504606846976⟩, ⟨(-1868395958126661 : ℚ) / 576460752303423488, (-53247599229481 : ℚ) / 18014398509481984⟩, ⟨(163735144244647 : ℚ) / 72057594037927936, (2927461506892177 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg8Trace.Q1.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
