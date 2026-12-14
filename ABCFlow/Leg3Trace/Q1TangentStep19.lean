/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState20
import ABCFlow.Leg3Data.Q1TangentState19
import ABCFlow.Leg3Trace.Q1Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(953447123037 : ℚ) / 576460752303423488, (135550690723 : ℚ) / 72057594037927936⟩, ⟨(-38882849831 : ℚ) / 144115188075855872, (-34157508343 : ℚ) / 144115188075855872⟩, ⟨(2104109749397 : ℚ) / 1152921504606846976, (288257759941 : ℚ) / 144115188075855872⟩], ![⟨(-21306308182461 : ℚ) / 288230376151711744, (-36145376201763 : ℚ) / 576460752303423488⟩, ⟨(-16052107128791 : ℚ) / 36028797018963968, (-242972824311453 : ℚ) / 576460752303423488⟩, ⟨(-239751623401687 : ℚ) / 576460752303423488, (-56534250473947 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg3Trace.Q1.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
