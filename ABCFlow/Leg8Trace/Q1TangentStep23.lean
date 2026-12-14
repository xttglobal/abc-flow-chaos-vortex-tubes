/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState24
import ABCFlow.Leg8Data.Q1TangentState23
import ABCFlow.Leg8Trace.Q1Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(966425243807 : ℚ) / 288230376151711744, (4380021969183 : ℚ) / 1152921504606846976⟩, ⟨(-150830077193 : ℚ) / 288230376151711744, (-480814492305 : ℚ) / 1152921504606846976⟩, ⟨(468763716709 : ℚ) / 144115188075855872, (1033046767367 : ℚ) / 288230376151711744⟩], ![⟨(-43774704685971 : ℚ) / 1152921504606846976, (-17376722527919 : ℚ) / 576460752303423488⟩, ⟨(-623913552984099 : ℚ) / 1152921504606846976, (-298299387757041 : ℚ) / 576460752303423488⟩, ⟨(-292035761295345 : ℚ) / 576460752303423488, (-279211882697547 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg8Trace.Q1.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
