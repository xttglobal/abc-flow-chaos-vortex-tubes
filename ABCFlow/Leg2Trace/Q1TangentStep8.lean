/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState9
import ABCFlow.Leg2Data.Q1TangentState8
import ABCFlow.Leg2Trace.Q1Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-2908821171 : ℚ) / 18014398509481984, (-2939818499 : ℚ) / 288230376151711744⟩, ⟨(-1605720074533 : ℚ) / 1152921504606846976, (-728256589527 : ℚ) / 576460752303423488⟩, ⟨(588129091143 : ℚ) / 576460752303423488, (1234314285129 : ℚ) / 1152921504606846976⟩], ![⟨(-155713382254839 : ℚ) / 576460752303423488, (-286279805936025 : ℚ) / 1152921504606846976⟩, ⟨(-211956827515349 : ℚ) / 1152921504606846976, (-87617254914855 : ℚ) / 576460752303423488⟩, ⟨(-174246813586237 : ℚ) / 1152921504606846976, (-18259458990155 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.Leg2Trace.Q1.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
