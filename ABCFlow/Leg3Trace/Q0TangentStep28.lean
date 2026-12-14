/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState29
import ABCFlow.Leg3Data.Q0TangentState28
import ABCFlow.Leg3Trace.Q0Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(372894385159 : ℚ) / 72057594037927936, (3405714159735 : ℚ) / 576460752303423488⟩, ⟨(-223449349095 : ℚ) / 144115188075855872, (-1390387694353 : ℚ) / 1152921504606846976⟩, ⟨(2518374604497 : ℚ) / 576460752303423488, (5594688719817 : ℚ) / 1152921504606846976⟩], ![⟨(-2263025560039 : ℚ) / 576460752303423488, (883054722739 : ℚ) / 288230376151711744⟩, ⟨(-730889080530729 : ℚ) / 1152921504606846976, (-88775917776145 : ℚ) / 144115188075855872⟩, ⟨(-336827392895925 : ℚ) / 576460752303423488, (-657110170748023 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg3Trace.Q0.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
