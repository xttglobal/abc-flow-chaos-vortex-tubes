/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState118
import ABCFlow.Leg7Data.Q2TangentState117
import ABCFlow.Leg7Trace.Q2Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(132177860101255 : ℚ) / 1152921504606846976, (80135681422349 : ℚ) / 576460752303423488⟩, ⟨(-7027008215417 : ℚ) / 72057594037927936, (-67064898764309 : ℚ) / 1152921504606846976⟩, ⟨(-157152760907039 : ℚ) / 576460752303423488, (-306058424758523 : ℚ) / 1152921504606846976⟩], ![⟨(605674665216079 : ℚ) / 1152921504606846976, (730014776593471 : ℚ) / 1152921504606846976⟩, ⟨(-171465770231081 : ℚ) / 576460752303423488, (-147959506408117 : ℚ) / 1152921504606846976⟩, ⟨(-613105259004883 : ℚ) / 576460752303423488, (-1159682543396077 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg7Trace.Q2.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
