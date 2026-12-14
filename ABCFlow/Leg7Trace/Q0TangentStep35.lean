/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState36
import ABCFlow.Leg7Data.Q0TangentState35
import ABCFlow.Leg7Trace.Q0Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(17508230498949 : ℚ) / 1152921504606846976, (20215354453395 : ℚ) / 1152921504606846976⟩, ⟨(-2272016128107 : ℚ) / 288230376151711744, (-7399512447483 : ℚ) / 1152921504606846976⟩, ⟨(12548832450665 : ℚ) / 1152921504606846976, (1782144090431 : ℚ) / 144115188075855872⟩], ![⟨(63788790574317 : ℚ) / 1152921504606846976, (79099093091123 : ℚ) / 1152921504606846976⟩, ⟨(-870223939986083 : ℚ) / 1152921504606846976, (-215260413771177 : ℚ) / 288230376151711744⟩, ⟨(-750395712350901 : ℚ) / 1152921504606846976, (-369038745092945 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg7Trace.Q0.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
