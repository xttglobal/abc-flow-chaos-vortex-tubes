/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState42
import ABCFlow.Leg2Data.Q0TangentState41
import ABCFlow.Leg2Trace.Q0Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(20586257365561 : ℚ) / 576460752303423488, (48055915237549 : ℚ) / 1152921504606846976⟩, ⟨(-29201857662937 : ℚ) / 1152921504606846976, (-24149197253805 : ℚ) / 1152921504606846976⟩, ⟨(28148707907815 : ℚ) / 1152921504606846976, (32899044545583 : ℚ) / 1152921504606846976⟩], ![⟨(213546225864557 : ℚ) / 1152921504606846976, (254401821651305 : ℚ) / 1152921504606846976⟩, ⟨(-205659520549803 : ℚ) / 288230376151711744, (-812317107213891 : ℚ) / 1152921504606846976⟩, ⟨(-122267692258347 : ℚ) / 288230376151711744, (-218252431053657 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg2Trace.Q0.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
