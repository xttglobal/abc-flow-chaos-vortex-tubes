/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState56
import ABCFlow.Leg6Data.Q0TangentState55
import ABCFlow.Leg6Trace.Q0Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(-33164224953085 : ℚ) / 1152921504606846976, (-6377925483451 : ℚ) / 288230376151711744⟩, ⟨(-62953825101911 : ℚ) / 1152921504606846976, (-429489918049 : ℚ) / 9007199254740992⟩, ⟨(44355320665503 : ℚ) / 1152921504606846976, (50877260486755 : ℚ) / 1152921504606846976⟩], ![⟨(-104086218161683 : ℚ) / 576460752303423488, (-67285005832637 : ℚ) / 576460752303423488⟩, ⟨(-283073309854345 : ℚ) / 576460752303423488, (-475186252670429 : ℚ) / 1152921504606846976⟩, ⟨(304795523042525 : ℚ) / 576460752303423488, (329423979027137 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg6Trace.Q0.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
