/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState141
import ABCFlow.Leg6Data.Q3TangentState140
import ABCFlow.Leg6Trace.Q3Step140

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step140 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step140
  inputBox := box140
  outputBox := box141
  tubeBox := ![![⟨(-235347910106069 : ℚ) / 1152921504606846976, (-214485356043497 : ℚ) / 1152921504606846976⟩, ⟨(10981663859803 : ℚ) / 36028797018963968, (188627327052521 : ℚ) / 576460752303423488⟩, ⟨(86847474459115 : ℚ) / 288230376151711744, (100763996649247 : ℚ) / 288230376151711744⟩], ![⟨(434564122800449 : ℚ) / 1152921504606846976, (268537821375645 : ℚ) / 576460752303423488⟩, ⟨(-156758779488597 : ℚ) / 144115188075855872, (-607161312090969 : ℚ) / 576460752303423488⟩, ⟨(-638483992422819 : ℚ) / 1152921504606846976, (-227661516054745 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step140_accepted : step140.check = true := by
  apply step140.check_of_parts ABCFlow.Leg6Trace.Q3.step140_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
