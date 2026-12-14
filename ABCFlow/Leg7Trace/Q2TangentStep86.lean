/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState87
import ABCFlow.Leg7Data.Q2TangentState86
import ABCFlow.Leg7Trace.Q2Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(56540379595337 : ℚ) / 1152921504606846976, (39501265746819 : ℚ) / 576460752303423488⟩, ⟨(-482983229569199 : ℚ) / 1152921504606846976, (-425530734412143 : ℚ) / 1152921504606846976⟩, ⟨(-541147118569865 : ℚ) / 1152921504606846976, (-481500682817537 : ℚ) / 1152921504606846976⟩], ![⟨(108980285776631 : ℚ) / 1152921504606846976, (193868042727113 : ℚ) / 1152921504606846976⟩, ⟨(-227752159400161 : ℚ) / 144115188075855872, (-1619714713010809 : ℚ) / 1152921504606846976⟩, ⟨(-875619832054579 : ℚ) / 576460752303423488, (-760108911386443 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg7Trace.Q2.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
