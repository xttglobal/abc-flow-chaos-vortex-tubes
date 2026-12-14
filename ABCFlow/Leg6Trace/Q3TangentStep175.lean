/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState176
import ABCFlow.Leg6Data.Q3TangentState175
import ABCFlow.Leg6Trace.Q3Step175

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step175 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step175
  inputBox := box175
  outputBox := box176
  tubeBox := ![![⟨(-72646138912517 : ℚ) / 576460752303423488, (-3589668952579 : ℚ) / 36028797018963968⟩, ⟨(107583654033421 : ℚ) / 576460752303423488, (17443951452685 : ℚ) / 72057594037927936⟩, ⟨(400734329194625 : ℚ) / 1152921504606846976, (437377189752993 : ℚ) / 1152921504606846976⟩], ![⟨(61514599427651 : ℚ) / 144115188075855872, (18398272928995 : ℚ) / 36028797018963968⟩, ⟨(-89102963970779 : ℚ) / 144115188075855872, (-254469695924743 : ℚ) / 576460752303423488⟩, ⟨(-560830490106901 : ℚ) / 576460752303423488, (-254708689430737 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step175_accepted : step175.check = true := by
  apply step175.check_of_parts ABCFlow.Leg6Trace.Q3.step175_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
