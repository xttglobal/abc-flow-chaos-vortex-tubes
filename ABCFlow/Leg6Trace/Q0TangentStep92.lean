/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState93
import ABCFlow.Leg6Data.Q0TangentState92
import ABCFlow.Leg6Trace.Q0Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-1280380548291 : ℚ) / 72057594037927936, (-18533084324809 : ℚ) / 1152921504606846976⟩, ⟨(-59523251318289 : ℚ) / 1152921504606846976, (-58351407488725 : ℚ) / 1152921504606846976⟩, ⟨(-75412723055497 : ℚ) / 1152921504606846976, (-4554521502811 : ℚ) / 72057594037927936⟩], ![⟨(38537143089833 : ℚ) / 1152921504606846976, (25623863874633 : ℚ) / 576460752303423488⟩, ⟨(-523929995614777 : ℚ) / 576460752303423488, (-515099558477365 : ℚ) / 576460752303423488⟩, ⟨(-473806369916373 : ℚ) / 576460752303423488, (-931939670545559 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg6Trace.Q0.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
