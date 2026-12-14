/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState112
import ABCFlow.Leg6Data.Q1TangentState111
import ABCFlow.Leg6Trace.Q1Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(-316407304549273 : ℚ) / 1152921504606846976, (-134873409673769 : ℚ) / 576460752303423488⟩, ⟨(161412007829459 : ℚ) / 1152921504606846976, (101654337565901 : ℚ) / 576460752303423488⟩, ⟨(-64276395599993 : ℚ) / 288230376151711744, (-224354338332991 : ℚ) / 1152921504606846976⟩], ![⟨(1148736377124671 : ℚ) / 1152921504606846976, (680658753055351 : ℚ) / 576460752303423488⟩, ⟨(-431171952117117 : ℚ) / 288230376151711744, (-195114107773477 : ℚ) / 144115188075855872⟩, ⟨(165306475298075 : ℚ) / 576460752303423488, (548966240231459 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg6Trace.Q1.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
