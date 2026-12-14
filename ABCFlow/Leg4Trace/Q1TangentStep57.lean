/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState58
import ABCFlow.Leg4Data.Q1TangentState57
import ABCFlow.Leg4Trace.Q1Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(430026499338813 : ℚ) / 1152921504606846976, (489013001035419 : ℚ) / 1152921504606846976⟩, ⟨(-53296709400353 : ℚ) / 144115188075855872, (-184374399007331 : ℚ) / 576460752303423488⟩, ⟨(335103971573883 : ℚ) / 1152921504606846976, (383326570360945 : ℚ) / 1152921504606846976⟩], ![⟨(1158775972438017 : ℚ) / 576460752303423488, (2648892250510177 : ℚ) / 1152921504606846976⟩, ⟨(-2718054090060771 : ℚ) / 1152921504606846976, (-1200022333968659 : ℚ) / 576460752303423488⟩, ⟨(859003487972327 : ℚ) / 576460752303423488, (1016535910329077 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.Leg4Trace.Q1.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
