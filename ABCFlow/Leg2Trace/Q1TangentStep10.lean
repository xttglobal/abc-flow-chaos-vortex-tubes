/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState11
import ABCFlow.Leg2Data.Q1TangentState10
import ABCFlow.Leg2Trace.Q1Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(84488237159 : ℚ) / 576460752303423488, (358482539231 : ℚ) / 1152921504606846976⟩, ⟨(-162858692817 : ℚ) / 144115188075855872, (-1140834123439 : ℚ) / 1152921504606846976⟩, ⟨(1266696885159 : ℚ) / 1152921504606846976, (327668246607 : ℚ) / 288230376151711744⟩], ![⟨(-65229116341055 : ℚ) / 288230376151711744, (-234680278536169 : ℚ) / 1152921504606846976⟩, ⟨(-270895244843663 : ℚ) / 1152921504606846976, (-240107912902085 : ℚ) / 1152921504606846976⟩, ⟨(-115682063576141 : ℚ) / 576460752303423488, (-202514741647483 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg2Trace.Q1.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
