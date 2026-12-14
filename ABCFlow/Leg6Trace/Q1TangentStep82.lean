/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState83
import ABCFlow.Leg6Data.Q1TangentState82
import ABCFlow.Leg6Trace.Q1Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(-19628711616801 : ℚ) / 1152921504606846976, (-4325240424745 : ℚ) / 288230376151711744⟩, ⟨(-14892127243879 : ℚ) / 288230376151711744, (-29419565190349 : ℚ) / 576460752303423488⟩, ⟨(-10597792646797 : ℚ) / 288230376151711744, (-37018059039063 : ℚ) / 1152921504606846976⟩], ![⟨(-53967514452137 : ℚ) / 576460752303423488, (-81282802872051 : ℚ) / 1152921504606846976⟩, ⟨(-856005244484285 : ℚ) / 1152921504606846976, (-52535093058097 : ℚ) / 72057594037927936⟩, ⟨(-314079750917697 : ℚ) / 576460752303423488, (-565357715600835 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg6Trace.Q1.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
