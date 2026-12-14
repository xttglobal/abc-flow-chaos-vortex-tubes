/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState128
import ABCFlow.Leg8Data.Q3TangentState127
import ABCFlow.Leg8Trace.Q3Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(642147354365707 : ℚ) / 1152921504606846976, (659759416004989 : ℚ) / 1152921504606846976⟩, ⟨(496967648474835 : ℚ) / 1152921504606846976, (128058004693861 : ℚ) / 288230376151711744⟩, ⟨(-740248286569201 : ℚ) / 1152921504606846976, (-180380446065229 : ℚ) / 288230376151711744⟩], ![⟨(2652229640842653 : ℚ) / 1152921504606846976, (2757641341355539 : ℚ) / 1152921504606846976⟩, ⟨(538308587428857 : ℚ) / 288230376151711744, (2243126495967381 : ℚ) / 1152921504606846976⟩, ⟨(-1554393893723709 : ℚ) / 576460752303423488, (-2995180358202791 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg8Trace.Q3.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
