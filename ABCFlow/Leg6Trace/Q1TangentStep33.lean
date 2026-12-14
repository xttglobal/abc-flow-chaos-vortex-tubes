/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState34
import ABCFlow.Leg6Data.Q1TangentState33
import ABCFlow.Leg6Trace.Q1Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(11014996936387 : ℚ) / 1152921504606846976, (13166873447173 : ℚ) / 1152921504606846976⟩, ⟨(-39658929360777 : ℚ) / 1152921504606846976, (-37529512086161 : ℚ) / 1152921504606846976⟩, ⟨(-15179408326115 : ℚ) / 1152921504606846976, (-12473358932461 : ℚ) / 1152921504606846976⟩], ![⟨(-159860405952897 : ℚ) / 1152921504606846976, (-13669419769423 : ℚ) / 144115188075855872⟩, ⟨(462909612269627 : ℚ) / 576460752303423488, (63592745312707 : ℚ) / 72057594037927936⟩, ⟨(292269451724547 : ℚ) / 288230376151711744, (1251679848510973 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg6Trace.Q1.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
