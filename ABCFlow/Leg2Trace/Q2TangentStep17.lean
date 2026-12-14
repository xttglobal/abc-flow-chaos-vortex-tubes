/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState18
import ABCFlow.Leg2Data.Q2TangentState17
import ABCFlow.Leg2Trace.Q2Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(1558824936481 : ℚ) / 1152921504606846976, (1793406731621 : ℚ) / 1152921504606846976⟩, ⟨(-432051059997 : ℚ) / 1152921504606846976, (-351663152257 : ℚ) / 1152921504606846976⟩, ⟨(474692690395 : ℚ) / 288230376151711744, (517127917429 : ℚ) / 288230376151711744⟩], ![⟨(-112483463285757 : ℚ) / 1152921504606846976, (-48232534457529 : ℚ) / 576460752303423488⟩, ⟨(-458652959396557 : ℚ) / 1152921504606846976, (-431262820610117 : ℚ) / 1152921504606846976⟩, ⟨(-425385436147847 : ℚ) / 1152921504606846976, (-198995383896795 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg2Trace.Q2.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
