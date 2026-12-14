/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState82
import ABCFlow.Leg3Data.Q1TangentState81
import ABCFlow.Leg3Trace.Q1Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(99780020213091 : ℚ) / 1152921504606846976, (110820326804107 : ℚ) / 1152921504606846976⟩, ⟨(-59073891751143 : ℚ) / 288230376151711744, (-108244531588919 : ℚ) / 576460752303423488⟩, ⟨(-65187935321933 : ℚ) / 288230376151711744, (-114424325246263 : ℚ) / 576460752303423488⟩], ![⟨(350142659269411 : ℚ) / 1152921504606846976, (206897951304723 : ℚ) / 576460752303423488⟩, ⟨(-1106687592011667 : ℚ) / 1152921504606846976, (-260177282033003 : ℚ) / 288230376151711744⟩, ⟨(-867687664766503 : ℚ) / 1152921504606846976, (-719638140516627 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.Leg3Trace.Q1.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
