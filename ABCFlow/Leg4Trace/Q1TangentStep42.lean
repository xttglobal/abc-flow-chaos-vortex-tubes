/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState43
import ABCFlow.Leg4Data.Q1TangentState42
import ABCFlow.Leg4Trace.Q1Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(21062413024835 : ℚ) / 576460752303423488, (3076948108827 : ℚ) / 72057594037927936⟩, ⟨(-15417457788541 : ℚ) / 576460752303423488, (-25537664781423 : ℚ) / 1152921504606846976⟩, ⟨(28925691614535 : ℚ) / 1152921504606846976, (33935342947403 : ℚ) / 1152921504606846976⟩], ![⟨(202532362460951 : ℚ) / 1152921504606846976, (241584223214047 : ℚ) / 1152921504606846976⟩, ⟨(-793853582356113 : ℚ) / 1152921504606846976, (-786034381131393 : ℚ) / 1152921504606846976⟩, ⟨(-237113278182241 : ℚ) / 576460752303423488, (-52625436474081 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg4Trace.Q1.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
