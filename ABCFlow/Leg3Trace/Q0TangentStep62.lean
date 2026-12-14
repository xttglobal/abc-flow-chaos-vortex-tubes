/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState63
import ABCFlow.Leg3Data.Q0TangentState62
import ABCFlow.Leg3Trace.Q0Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(600779703500345 : ℚ) / 1152921504606846976, (306134660747463 : ℚ) / 576460752303423488⟩, ⟨(-143943663637649 : ℚ) / 288230376151711744, (-279046700551175 : ℚ) / 576460752303423488⟩, ⟨(455495926805865 : ℚ) / 1152921504606846976, (117096553439415 : ℚ) / 288230376151711744⟩], ![⟨(1848086716553605 : ℚ) / 576460752303423488, (1888301640662299 : ℚ) / 576460752303423488⟩, ⟨(-3956939428137439 : ℚ) / 1152921504606846976, (-3852851039687969 : ℚ) / 1152921504606846976⟩, ⟨(1517900038624861 : ℚ) / 576460752303423488, (3124004853420763 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg3Trace.Q0.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
