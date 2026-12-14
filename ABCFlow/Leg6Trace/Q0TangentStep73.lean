/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState74
import ABCFlow.Leg6Data.Q0TangentState73
import ABCFlow.Leg6Trace.Q0Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(-17122765097109 : ℚ) / 288230376151711744, (-58102003857211 : ℚ) / 1152921504606846976⟩, ⟨(-95290390083079 : ℚ) / 1152921504606846976, (-21402395263165 : ℚ) / 288230376151711744⟩, ⟨(23092739428889 : ℚ) / 1152921504606846976, (35772454310911 : ℚ) / 1152921504606846976⟩], ![⟨(-290031461375043 : ℚ) / 576460752303423488, (-482768508773135 : ℚ) / 1152921504606846976⟩, ⟨(-531877776905521 : ℚ) / 576460752303423488, (-490257486838399 : ℚ) / 576460752303423488⟩, ⟨(7082466674789 : ℚ) / 72057594037927936, (62702431545897 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg6Trace.Q0.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
