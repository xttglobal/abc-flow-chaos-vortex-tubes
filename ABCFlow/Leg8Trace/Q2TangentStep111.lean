/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState112
import ABCFlow.Leg8Data.Q2TangentState111
import ABCFlow.Leg8Trace.Q2Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(4371962068581 : ℚ) / 144115188075855872, (27522147145135 : ℚ) / 576460752303423488⟩, ⟨(-75281369364093 : ℚ) / 288230376151711744, (-62863299841347 : ℚ) / 288230376151711744⟩, ⟨(-5931476725295 : ℚ) / 18014398509481984, (-42403912354663 : ℚ) / 144115188075855872⟩], ![⟨(115835784325139 : ℚ) / 576460752303423488, (151311573828555 : ℚ) / 576460752303423488⟩, ⟨(-511480455767073 : ℚ) / 576460752303423488, (-838529565505603 : ℚ) / 1152921504606846976⟩, ⟨(-646752520323143 : ℚ) / 576460752303423488, (-144856857421027 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg8Trace.Q2.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
