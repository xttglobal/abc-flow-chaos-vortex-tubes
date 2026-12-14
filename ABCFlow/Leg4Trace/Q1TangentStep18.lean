/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState19
import ABCFlow.Leg4Data.Q1TangentState18
import ABCFlow.Leg4Trace.Q1Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(1569894079571 : ℚ) / 1152921504606846976, (896863349841 : ℚ) / 576460752303423488⟩, ⟨(-165652465203 : ℚ) / 576460752303423488, (-278076869567 : ℚ) / 1152921504606846976⟩, ⟨(451492052217 : ℚ) / 288230376151711744, (1974583977631 : ℚ) / 1152921504606846976⟩], ![⟨(-99546096821041 : ℚ) / 1152921504606846976, (-2667348853749 : ℚ) / 36028797018963968⟩, ⟨(-242958108538659 : ℚ) / 576460752303423488, (-458297807701665 : ℚ) / 1152921504606846976⟩, ⟨(-227146334661869 : ℚ) / 576460752303423488, (-426827756918571 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg4Trace.Q1.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
