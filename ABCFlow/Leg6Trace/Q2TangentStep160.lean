/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState161
import ABCFlow.Leg6Data.Q2TangentState160
import ABCFlow.Leg6Trace.Q2Step160

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step160 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step160
  inputBox := box160
  outputBox := box161
  tubeBox := ![![⟨(21704484022633 : ℚ) / 72057594037927936, (191061608043707 : ℚ) / 576460752303423488⟩, ⟨(1683820265046297 : ℚ) / 1152921504606846976, (1834723861458659 : ℚ) / 1152921504606846976⟩, ⟨(895236970629683 : ℚ) / 576460752303423488, (1937752056886991 : ℚ) / 1152921504606846976⟩], ![⟨(-102032996954627 : ℚ) / 144115188075855872, (-343050870270057 : ℚ) / 576460752303423488⟩, ⟨(-2315185684803303 : ℚ) / 576460752303423488, (-2097556238170021 : ℚ) / 576460752303423488⟩, ⟨(-4623744336468501 : ℚ) / 1152921504606846976, (-4200842521925701 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step160_accepted : step160.check = true := by
  apply step160.check_of_parts ABCFlow.Leg6Trace.Q2.step160_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
