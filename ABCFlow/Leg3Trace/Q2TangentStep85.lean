/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState86
import ABCFlow.Leg3Data.Q2TangentState85
import ABCFlow.Leg3Trace.Q2Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(11336335760223 : ℚ) / 288230376151711744, (15590880542659 : ℚ) / 288230376151711744⟩, ⟨(-371113572035669 : ℚ) / 1152921504606846976, (-327193705751669 : ℚ) / 1152921504606846976⟩, ⟨(-104228677280671 : ℚ) / 288230376151711744, (-185612536361101 : ℚ) / 576460752303423488⟩], ![⟨(26659848059651 : ℚ) / 288230376151711744, (90080231319091 : ℚ) / 576460752303423488⟩, ⟨(-200433845970595 : ℚ) / 144115188075855872, (-1428312154574359 : ℚ) / 1152921504606846976⟩, ⟨(-771825996161405 : ℚ) / 576460752303423488, (-671105736448131 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg3Trace.Q2.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
