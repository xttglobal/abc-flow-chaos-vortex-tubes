/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState40
import ABCFlow.Leg8Data.Q1TangentState39
import ABCFlow.Leg8Trace.Q1Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(34511184546499 : ℚ) / 1152921504606846976, (20085255141073 : ℚ) / 576460752303423488⟩, ⟨(-22613756020541 : ℚ) / 1152921504606846976, (-4658555606335 : ℚ) / 288230376151711744⟩, ⟨(5922558207235 : ℚ) / 288230376151711744, (27472570832105 : ℚ) / 1152921504606846976⟩], ![⟨(74915646703403 : ℚ) / 576460752303423488, (44876914906271 : ℚ) / 288230376151711744⟩, ⟨(-815507893131823 : ℚ) / 1152921504606846976, (-810967204242873 : ℚ) / 1152921504606846976⟩, ⟨(-291084274156749 : ℚ) / 576460752303423488, (-271579250092537 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg8Trace.Q1.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
