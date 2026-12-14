/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState48
import ABCFlow.Leg8Data.Q2TangentState47
import ABCFlow.Leg8Trace.Q2Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(119425392825265 : ℚ) / 1152921504606846976, (140030001616121 : ℚ) / 1152921504606846976⟩, ⟨(-100517609316341 : ℚ) / 1152921504606846976, (-83627966967225 : ℚ) / 1152921504606846976⟩, ⟨(84224758394679 : ℚ) / 1152921504606846976, (99688328551317 : ℚ) / 1152921504606846976⟩], ![⟨(588201243061041 : ℚ) / 1152921504606846976, (696381266932879 : ℚ) / 1152921504606846976⟩, ⟨(-1050524850809279 : ℚ) / 1152921504606846976, (-491126266740637 : ℚ) / 576460752303423488⟩, ⟨(-52998447708597 : ℚ) / 1152921504606846976, (31191492083705 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg8Trace.Q2.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
