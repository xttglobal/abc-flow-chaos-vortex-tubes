/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState154
import ABCFlow.Leg6Data.Q1TangentState153
import ABCFlow.Leg6Trace.Q1Step153

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step153 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step153
  inputBox := box153
  outputBox := box154
  tubeBox := ![![⟨(211015515505685 : ℚ) / 1152921504606846976, (67677769575429 : ℚ) / 288230376151711744⟩, ⟨(94548661302627 : ℚ) / 72057594037927936, (1683167007452407 : ℚ) / 1152921504606846976⟩, ⟨(788734323106105 : ℚ) / 576460752303423488, (1742716811550479 : ℚ) / 1152921504606846976⟩], ![⟨(-737082654216357 : ℚ) / 1152921504606846976, (-150952247272871 : ℚ) / 288230376151711744⟩, ⟨(-4261257945973221 : ℚ) / 1152921504606846976, (-1894622824677539 : ℚ) / 576460752303423488⟩, ⟨(-4091055899717329 : ℚ) / 1152921504606846976, (-1807638660093971 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step153_accepted : step153.check = true := by
  apply step153.check_of_parts ABCFlow.Leg6Trace.Q1.step153_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
