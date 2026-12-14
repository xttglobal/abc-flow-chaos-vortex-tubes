/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState71
import ABCFlow.Leg3Data.Q1TangentState70
import ABCFlow.Leg3Trace.Q1Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(279252686556605 : ℚ) / 1152921504606846976, (321260899977783 : ℚ) / 1152921504606846976⟩, ⟨(-156283913587551 : ℚ) / 576460752303423488, (-34094167847753 : ℚ) / 144115188075855872⟩, ⟨(92725470639971 : ℚ) / 1152921504606846976, (142610368566931 : ℚ) / 1152921504606846976⟩], ![⟨(1529802211640683 : ℚ) / 1152921504606846976, (1816363307879581 : ℚ) / 1152921504606846976⟩, ⟨(-519346735375797 : ℚ) / 288230376151711744, (-1787836184828687 : ℚ) / 1152921504606846976⟩, ⟨(484015597846445 : ℚ) / 576460752303423488, (632769425863403 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg3Trace.Q1.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
