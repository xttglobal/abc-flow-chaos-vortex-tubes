/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState19
import ABCFlow.Leg4Data.Q3TangentState18
import ABCFlow.Leg4Trace.Q3Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(784772753113 : ℚ) / 576460752303423488, (14010014449 : ℚ) / 9007199254740992⟩, ⟨(-331526846595 : ℚ) / 1152921504606846976, (-278283054443 : ℚ) / 1152921504606846976⟩, ⟨(451343061575 : ℚ) / 288230376151711744, (493478622985 : ℚ) / 288230376151711744⟩], ![⟨(-99478287642605 : ℚ) / 1152921504606846976, (-21320597768045 : ℚ) / 288230376151711744⟩, ⟨(-486077686895069 : ℚ) / 1152921504606846976, (-458425742350503 : ℚ) / 1152921504606846976⟩, ⟨(-454473948073369 : ℚ) / 1152921504606846976, (-213496107046237 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg4Trace.Q3.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
