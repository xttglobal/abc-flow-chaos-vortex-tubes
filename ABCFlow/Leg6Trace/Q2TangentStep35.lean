/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState36
import ABCFlow.Leg6Data.Q2TangentState35
import ABCFlow.Leg6Trace.Q2Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(14140950477615 : ℚ) / 1152921504606846976, (15504616014369 : ℚ) / 1152921504606846976⟩, ⟨(-35343066739909 : ℚ) / 1152921504606846976, (-32986819527097 : ℚ) / 1152921504606846976⟩, ⟨(-4860119790333 : ℚ) / 576460752303423488, (-6801091470883 : ℚ) / 1152921504606846976⟩], ![⟨(-30816155528665 : ℚ) / 576460752303423488, (-2750176214173 : ℚ) / 288230376151711744⟩, ⟨(725864930778549 : ℚ) / 1152921504606846976, (830064503248975 : ℚ) / 1152921504606846976⟩, ⟨(62246016822817 : ℚ) / 72057594037927936, (1085273769636209 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg6Trace.Q2.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
