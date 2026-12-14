/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState122
import ABCFlow.Leg4Data.Q0TangentState121
import ABCFlow.Leg4Trace.Q0Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(211687246207901 : ℚ) / 1152921504606846976, (252500976942143 : ℚ) / 1152921504606846976⟩, ⟨(38322994519235 : ℚ) / 1152921504606846976, (89404805356869 : ℚ) / 1152921504606846976⟩, ⟨(-89549959922555 : ℚ) / 288230376151711744, (-324593222466773 : ℚ) / 1152921504606846976⟩], ![⟨(867362454919225 : ℚ) / 1152921504606846976, (523275175918671 : ℚ) / 576460752303423488⟩, ⟨(62087833537637 : ℚ) / 288230376151711744, (461866987858137 : ℚ) / 1152921504606846976⟩, ⟨(-1414049483327583 : ℚ) / 1152921504606846976, (-621932133896201 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg4Trace.Q0.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
