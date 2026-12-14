/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState43
import ABCFlow.Leg7Data.Q1TangentState42
import ABCFlow.Leg7Trace.Q1Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(24687908536837 : ℚ) / 576460752303423488, (1800785090469 : ℚ) / 36028797018963968⟩, ⟨(-35145577371849 : ℚ) / 1152921504606846976, (-7276608331041 : ℚ) / 288230376151711744⟩, ⟨(8365007775541 : ℚ) / 288230376151711744, (39138798647695 : ℚ) / 1152921504606846976⟩], ![⟨(235353983778613 : ℚ) / 1152921504606846976, (279918384681645 : ℚ) / 1152921504606846976⟩, ⟨(-905209063973591 : ℚ) / 1152921504606846976, (-27926207268587 : ℚ) / 36028797018963968⟩, ⟨(-135907926787961 : ℚ) / 288230376151711744, (-486471508230223 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg7Trace.Q1.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
