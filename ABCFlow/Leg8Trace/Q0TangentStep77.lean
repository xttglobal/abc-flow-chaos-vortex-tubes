/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState78
import ABCFlow.Leg8Data.Q0TangentState77
import ABCFlow.Leg8Trace.Q0Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(85619403279769 : ℚ) / 576460752303423488, (94411801570603 : ℚ) / 576460752303423488⟩, ⟨(-114575552677313 : ℚ) / 576460752303423488, (-224818187077391 : ℚ) / 1152921504606846976⟩, ⟨(-175160404013785 : ℚ) / 1152921504606846976, (-69309118325701 : ℚ) / 576460752303423488⟩], ![⟨(297610965602853 : ℚ) / 576460752303423488, (5435293333761 : ℚ) / 9007199254740992⟩, ⟨(-532932938854465 : ℚ) / 576460752303423488, (-250465870571255 : ℚ) / 288230376151711744⟩, ⟨(-326695482045247 : ℚ) / 1152921504606846976, (-168687169241351 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg8Trace.Q0.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
