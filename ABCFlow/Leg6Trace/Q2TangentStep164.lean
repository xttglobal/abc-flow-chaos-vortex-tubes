/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState165
import ABCFlow.Leg6Data.Q2TangentState164
import ABCFlow.Leg6Trace.Q2Step164

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step164 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step164
  inputBox := box164
  outputBox := box165
  tubeBox := ![![⟨(90037630940291 : ℚ) / 576460752303423488, (115068061533689 : ℚ) / 576460752303423488⟩, ⟨(544809970264689 : ℚ) / 576460752303423488, (628477573238449 : ℚ) / 576460752303423488⟩, ⟨(1181096901901031 : ℚ) / 1152921504606846976, (84694026301431 : ℚ) / 72057594037927936⟩], ![⟨(-365646055044921 : ℚ) / 1152921504606846976, (-107288944731791 : ℚ) / 576460752303423488⟩, ⟨(-3211404678749797 : ℚ) / 1152921504606846976, (-688265761369997 : ℚ) / 288230376151711744⟩, ⟨(-3224910332306447 : ℚ) / 1152921504606846976, (-1378538808847609 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step164_accepted : step164.check = true := by
  apply step164.check_of_parts ABCFlow.Leg6Trace.Q2.step164_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
