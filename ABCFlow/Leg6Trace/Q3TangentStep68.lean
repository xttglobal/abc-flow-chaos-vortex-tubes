/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState69
import ABCFlow.Leg6Data.Q3TangentState68
import ABCFlow.Leg6Trace.Q3Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(-59842222969211 : ℚ) / 576460752303423488, (-110384789703569 : ℚ) / 1152921504606846976⟩, ⟨(-73242630014909 : ℚ) / 576460752303423488, (-136398825468195 : ℚ) / 1152921504606846976⟩, ⟨(43818352461499 : ℚ) / 576460752303423488, (100006557391919 : ℚ) / 1152921504606846976⟩], ![⟨(-264195443961005 : ℚ) / 288230376151711744, (-121205944136365 : ℚ) / 144115188075855872⟩, ⟨(-754142123225471 : ℚ) / 576460752303423488, (-709693064867825 : ℚ) / 576460752303423488⟩, ⟨(203583477176441 : ℚ) / 288230376151711744, (952315981400015 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg6Trace.Q3.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
