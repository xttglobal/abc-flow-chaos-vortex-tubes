/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState40
import ABCFlow.Leg3Data.Q0TangentState39
import ABCFlow.Leg3Trace.Q0Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(28276719656527 : ℚ) / 1152921504606846976, (32919121342101 : ℚ) / 1152921504606846976⟩, ⟨(-9295528643957 : ℚ) / 576460752303423488, (-15319733598313 : ℚ) / 1152921504606846976⟩, ⟨(19427207288747 : ℚ) / 1152921504606846976, (5634262281811 : ℚ) / 288230376151711744⟩], ![⟨(147112822165111 : ℚ) / 1152921504606846976, (176335876742425 : ℚ) / 1152921504606846976⟩, ⟨(-805059050521039 : ℚ) / 1152921504606846976, (-800953813993175 : ℚ) / 1152921504606846976⟩, ⟨(-575132969999039 : ℚ) / 1152921504606846976, (-268147656555091 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg3Trace.Q0.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
