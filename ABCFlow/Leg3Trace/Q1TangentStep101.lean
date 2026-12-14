/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState102
import ABCFlow.Leg3Data.Q1TangentState101
import ABCFlow.Leg3Trace.Q1Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-183089954675677 : ℚ) / 1152921504606846976, (-79040423533011 : ℚ) / 576460752303423488⟩, ⟨(-876263036264751 : ℚ) / 1152921504606846976, (-393409413580963 : ℚ) / 576460752303423488⟩, ⟨(-935081782432873 : ℚ) / 1152921504606846976, (-422637701819661 : ℚ) / 576460752303423488⟩], ![⟨(-649015768200203 : ℚ) / 1152921504606846976, (-534935249562429 : ℚ) / 1152921504606846976⟩, ⟨(-3567254885691419 : ℚ) / 1152921504606846976, (-1594227278174975 : ℚ) / 576460752303423488⟩, ⟨(-1847557086926609 : ℚ) / 576460752303423488, (-414981421923667 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg3Trace.Q1.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
