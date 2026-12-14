/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState49
import ABCFlow.Leg7Data.Q1TangentState48
import ABCFlow.Leg7Trace.Q1Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(63060100546641 : ℚ) / 576460752303423488, (147888174926777 : ℚ) / 1152921504606846976⟩, ⟨(-106373442251587 : ℚ) / 1152921504606846976, (-11066989002699 : ℚ) / 144115188075855872⟩, ⟨(44335125473545 : ℚ) / 576460752303423488, (52502781948225 : ℚ) / 576460752303423488⟩], ![⟨(643907095137247 : ℚ) / 1152921504606846976, (762307099515575 : ℚ) / 1152921504606846976⟩, ⟨(-1145947465960159 : ℚ) / 1152921504606846976, (-1070934222405687 : ℚ) / 1152921504606846976⟩, ⟨(-28807626452439 : ℚ) / 576460752303423488, (4272947803831 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg7Trace.Q1.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
