/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState82
import ABCFlow.Leg7Data.Q0TangentState81
import ABCFlow.Leg7Trace.Q0Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(8826463639831 : ℚ) / 72057594037927936, (155532561273175 : ℚ) / 1152921504606846976⟩, ⟨(-281901428328915 : ℚ) / 1152921504606846976, (-262120212179297 : ℚ) / 1152921504606846976⟩, ⟨(-297498690938017 : ℚ) / 1152921504606846976, (-2016261336803 : ℚ) / 9007199254740992⟩], ![⟨(222344573403421 : ℚ) / 576460752303423488, (130677054797837 : ℚ) / 288230376151711744⟩, ⟨(-1179800196328887 : ℚ) / 1152921504606846976, (-4408574577177 : ℚ) / 4503599627370496⟩, ⟨(-410779918654079 : ℚ) / 576460752303423488, (-659386200637889 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.Leg7Trace.Q0.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
