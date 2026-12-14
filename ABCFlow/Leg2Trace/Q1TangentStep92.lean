/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState93
import ABCFlow.Leg2Data.Q1TangentState92
import ABCFlow.Leg2Trace.Q1Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-18841514994379 : ℚ) / 144115188075855872, (-116981839559291 : ℚ) / 1152921504606846976⟩, ⟨(-232869221125729 : ℚ) / 288230376151711744, (-419639373017149 : ℚ) / 576460752303423488⟩, ⟨(-480723125795059 : ℚ) / 576460752303423488, (-436077343393677 : ℚ) / 576460752303423488⟩], ![⟨(-150823480800977 : ℚ) / 288230376151711744, (-60474459051973 : ℚ) / 144115188075855872⟩, ⟨(-1809552464929403 : ℚ) / 576460752303423488, (-3253491188698465 : ℚ) / 1152921504606846976⟩, ⟨(-3573716876855477 : ℚ) / 1152921504606846976, (-1604619432722273 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg2Trace.Q1.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
