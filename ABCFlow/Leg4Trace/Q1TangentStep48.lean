/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState49
import ABCFlow.Leg4Data.Q1TangentState48
import ABCFlow.Leg4Trace.Q1Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(108415804324679 : ℚ) / 1152921504606846976, (63625983913441 : ℚ) / 576460752303423488⟩, ⟨(-23334753784427 : ℚ) / 288230376151711744, (-38848144826551 : ℚ) / 576460752303423488⟩, ⟨(38878536646689 : ℚ) / 576460752303423488, (11527256487413 : ℚ) / 144115188075855872⟩], ![⟨(560194021610233 : ℚ) / 1152921504606846976, (664119660768613 : ℚ) / 1152921504606846976⟩, ⟨(-999744773948481 : ℚ) / 1152921504606846976, (-933723155744031 : ℚ) / 1152921504606846976⟩, ⟨(-1985580476085 : ℚ) / 72057594037927936, (81273803887253 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg4Trace.Q1.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
