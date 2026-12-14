/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState37
import ABCFlow.Leg7Data.Q1TangentState36
import ABCFlow.Leg7Trace.Q1Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(20196912217577 : ℚ) / 1152921504606846976, (23361061913943 : ℚ) / 1152921504606846976⟩, ⟨(-5550777165279 : ℚ) / 576460752303423488, (-4536509023175 : ℚ) / 576460752303423488⟩, ⟨(7122183679373 : ℚ) / 576460752303423488, (2031912823213 : ℚ) / 144115188075855872⟩], ![⟨(79032647452627 : ℚ) / 1152921504606846976, (96684715227045 : ℚ) / 1152921504606846976⟩, ⟨(-218854805777561 : ℚ) / 288230376151711744, (-434115009233615 : ℚ) / 576460752303423488⟩, ⟨(-11548733101119 : ℚ) / 18014398509481984, (-721304914608945 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.Leg7Trace.Q1.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
