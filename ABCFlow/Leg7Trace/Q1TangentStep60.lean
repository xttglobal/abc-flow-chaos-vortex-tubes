/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState61
import ABCFlow.Leg7Data.Q1TangentState60
import ABCFlow.Leg7Trace.Q1Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(341513412232759 : ℚ) / 576460752303423488, (373553269536647 : ℚ) / 576460752303423488⟩, ⟨(-675858633743835 : ℚ) / 1152921504606846976, (-76209753634557 : ℚ) / 144115188075855872⟩, ⟨(526460198720935 : ℚ) / 1152921504606846976, (577344729767861 : ℚ) / 1152921504606846976⟩], ![⟨(1825664250408163 : ℚ) / 576460752303423488, (2003911732393485 : ℚ) / 576460752303423488⟩, ⟨(-4097749906630619 : ℚ) / 1152921504606846976, (-3734031026795993 : ℚ) / 1152921504606846976⟩, ⟨(2869560212590215 : ℚ) / 1152921504606846976, (3209208734532295 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg7Trace.Q1.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
