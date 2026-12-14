/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState58
import ABCFlow.Leg6Data.Q0TangentState57
import ABCFlow.Leg6Trace.Q0Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(-51891124760437 : ℚ) / 1152921504606846976, (-41906995609937 : ℚ) / 1152921504606846976⟩, ⟨(-82618787756461 : ℚ) / 1152921504606846976, (-72124158566517 : ℚ) / 1152921504606846976⟩, ⟨(3640361697093 : ℚ) / 72057594037927936, (33302491196043 : ℚ) / 576460752303423488⟩], ![⟨(-387313557107663 : ℚ) / 1152921504606846976, (-290888451226457 : ℚ) / 1152921504606846976⟩, ⟨(-780095810718233 : ℚ) / 1152921504606846976, (-333078568440879 : ℚ) / 576460752303423488⟩, ⟨(357740723113879 : ℚ) / 576460752303423488, (195874877342675 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.Leg6Trace.Q0.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
