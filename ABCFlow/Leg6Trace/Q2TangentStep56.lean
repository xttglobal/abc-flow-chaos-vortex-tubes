/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState57
import ABCFlow.Leg6Data.Q2TangentState56
import ABCFlow.Leg6Trace.Q2Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(-2623247106933 : ℚ) / 72057594037927936, (-33172452042925 : ℚ) / 1152921504606846976⟩, ⟨(-72188475870029 : ℚ) / 1152921504606846976, (-62955671758045 : ℚ) / 1152921504606846976⟩, ⟨(50882516631927 : ℚ) / 1152921504606846976, (14582121489395 : ℚ) / 288230376151711744⟩], ![⟨(-293742348760571 : ℚ) / 1152921504606846976, (-208701553377689 : ℚ) / 1152921504606846976⟩, ⟨(-334607328571677 : ℚ) / 576460752303423488, (-566671773830059 : ℚ) / 1152921504606846976⟩, ⟨(659208321408547 : ℚ) / 1152921504606846976, (718182069128575 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg6Trace.Q2.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
