/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState99
import ABCFlow.Leg8Data.Q0TangentState98
import ABCFlow.Leg8Trace.Q0Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-270692251410621 : ℚ) / 1152921504606846976, (-260161643706565 : ℚ) / 1152921504606846976⟩, ⟨(-319280987268371 : ℚ) / 288230376151711744, (-304177938308645 : ℚ) / 288230376151711744⟩, ⟨(-1335995017514179 : ℚ) / 1152921504606846976, (-10017409764813 : ℚ) / 9007199254740992⟩], ![⟨(-425975666417453 : ℚ) / 576460752303423488, (-795836020403581 : ℚ) / 1152921504606846976⟩, ⟨(-4313401067665419 : ℚ) / 1152921504606846976, (-4087458680745845 : ℚ) / 1152921504606846976⟩, ⟨(-1095586528468095 : ℚ) / 288230376151711744, (-2091481455608623 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg8Trace.Q0.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
