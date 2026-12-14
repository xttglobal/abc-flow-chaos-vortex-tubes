/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState183
import ABCFlow.Leg6Data.Q2TangentState182
import ABCFlow.Leg6Trace.Q2Step182

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step182 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step182
  inputBox := box182
  outputBox := box183
  tubeBox := ![![⟨(-108722233026159 : ℚ) / 288230376151711744, (-349980348715713 : ℚ) / 1152921504606846976⟩, ⟨(-50220049253377 : ℚ) / 288230376151711744, (-13747187250983 : ℚ) / 144115188075855872⟩, ⟨(480800941521643 : ℚ) / 1152921504606846976, (559750751530679 : ℚ) / 1152921504606846976⟩], ![⟨(1141587217092397 : ℚ) / 1152921504606846976, (91193733324419 : ℚ) / 72057594037927936⟩, ⟨(113265765642737 : ℚ) / 288230376151711744, (24272918295927 : ℚ) / 36028797018963968⟩, ⟨(-864132995986251 : ℚ) / 576460752303423488, (-698002060517217 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step182_accepted : step182.check = true := by
  apply step182.check_of_parts ABCFlow.Leg6Trace.Q2.step182_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
