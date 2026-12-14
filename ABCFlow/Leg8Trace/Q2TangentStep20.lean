/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState21
import ABCFlow.Leg8Data.Q2TangentState20
import ABCFlow.Leg8Trace.Q2Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(332182464601 : ℚ) / 144115188075855872, (3014214476003 : ℚ) / 1152921504606846976⟩, ⟨(-366516604069 : ℚ) / 1152921504606846976, (-172729784793 : ℚ) / 576460752303423488⟩, ⟨(2823354542971 : ℚ) / 1152921504606846976, (3099921713149 : ℚ) / 1152921504606846976⟩], ![⟨(-1143722296175 : ℚ) / 18014398509481984, (-61500418400669 : ℚ) / 1152921504606846976⟩, ⟨(-271407691045175 : ℚ) / 576460752303423488, (-514798342574991 : ℚ) / 1152921504606846976⟩, ⟨(-31747333113647 : ℚ) / 72057594037927936, (-480731821909935 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg8Trace.Q2.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
