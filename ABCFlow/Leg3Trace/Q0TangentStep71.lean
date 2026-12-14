/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState72
import ABCFlow.Leg3Data.Q0TangentState71
import ABCFlow.Leg3Trace.Q0Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(247908024356527 : ℚ) / 1152921504606846976, (284771851274819 : ℚ) / 1152921504606846976⟩, ⟨(-278759783840907 : ℚ) / 1152921504606846976, (-30550263990075 : ℚ) / 144115188075855872⟩, ⟨(50826142831533 : ℚ) / 1152921504606846976, (96901235477419 : ℚ) / 1152921504606846976⟩], ![⟨(657247912476799 : ℚ) / 576460752303423488, (783049862307097 : ℚ) / 576460752303423488⟩, ⟨(-1826285156927955 : ℚ) / 1152921504606846976, (-98312993786169 : ℚ) / 72057594037927936⟩, ⟨(362216355120141 : ℚ) / 576460752303423488, (995621540949647 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg3Trace.Q0.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
