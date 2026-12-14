/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState74
import ABCFlow.Leg8Data.Q2TangentState73
import ABCFlow.Leg8Trace.Q2Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(244409411470839 : ℚ) / 1152921504606846976, (277795721436437 : ℚ) / 1152921504606846976⟩, ⟨(-279180863231167 : ℚ) / 1152921504606846976, (-15667779118473 : ℚ) / 72057594037927936⟩, ⟨(-13808114614451 : ℚ) / 576460752303423488, (9967521964789 : ℚ) / 576460752303423488⟩], ![⟨(1011415444628587 : ℚ) / 1152921504606846976, (300801211933357 : ℚ) / 288230376151711744⟩, ⟨(-184592952504203 : ℚ) / 144115188075855872, (-645317593725907 : ℚ) / 576460752303423488⟩, ⟨(157561103998453 : ℚ) / 576460752303423488, (67735029593179 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg8Trace.Q2.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
