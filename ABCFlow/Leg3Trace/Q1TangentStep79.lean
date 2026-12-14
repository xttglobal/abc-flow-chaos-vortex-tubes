/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState80
import ABCFlow.Leg3Data.Q1TangentState79
import ABCFlow.Leg3Trace.Q1Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(15008122243869 : ℚ) / 144115188075855872, (131537330601787 : ℚ) / 1152921504606846976⟩, ⟨(-50591544369177 : ℚ) / 288230376151711744, (-191925538964605 : ℚ) / 1152921504606846976⟩, ⟨(-99680035336597 : ℚ) / 576460752303423488, (-42509663253695 : ℚ) / 288230376151711744⟩], ![⟨(115474761062587 : ℚ) / 288230376151711744, (268818731324619 : ℚ) / 576460752303423488⟩, ⟨(-505985016996989 : ℚ) / 576460752303423488, (-991808115207965 : ℚ) / 1152921504606846976⟩, ⟨(-589597034346729 : ℚ) / 1152921504606846976, (-445579450972005 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg3Trace.Q1.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
