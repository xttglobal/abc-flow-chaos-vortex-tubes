/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState38
import ABCFlow.Leg7Data.Q3TangentState37
import ABCFlow.Leg7Trace.Q3Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(23328535156017 : ℚ) / 1152921504606846976, (13514364310727 : ℚ) / 576460752303423488⟩, ⟨(-13506765595601 : ℚ) / 1152921504606846976, (-5407512809 : ℚ) / 562949953421312⟩, ⟨(16232470443243 : ℚ) / 1152921504606846976, (18606463206445 : ℚ) / 1152921504606846976⟩], ![⟨(24229238345555 : ℚ) / 288230376151711744, (7339485906027 : ℚ) / 72057594037927936⟩, ⟨(-880312171596137 : ℚ) / 1152921504606846976, (-874681074893285 : ℚ) / 1152921504606846976⟩, ⟨(-45179212141761 : ℚ) / 72057594037927936, (-699292641033983 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg7Trace.Q3.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
