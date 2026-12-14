/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState15
import ABCFlow.N0ReturnData.Q0TangentState14
import ABCFlow.N0ReturnTrace.Q0Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(502258719633 : ℚ) / 576460752303423488, (609308939239 : ℚ) / 576460752303423488⟩, ⟨(-776533689777 : ℚ) / 1152921504606846976, (-635717607855 : ℚ) / 1152921504606846976⟩, ⟨(1633576991357 : ℚ) / 1152921504606846976, (1747587054387 : ℚ) / 1152921504606846976⟩], ![⟨(-10378961903155 : ℚ) / 72057594037927936, (-144447590851929 : ℚ) / 1152921504606846976⟩, ⟨(-377467332625847 : ℚ) / 1152921504606846976, (-10964219452285 : ℚ) / 36028797018963968⟩, ⟨(-10732342862359 : ℚ) / 36028797018963968, (-39441883256563 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.N0ReturnTrace.Q0.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
