/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState119
import ABCFlow.Leg7Data.Q1TangentState118
import ABCFlow.Leg7Trace.Q1Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(77718760163501 : ℚ) / 576460752303423488, (93670023695803 : ℚ) / 576460752303423488⟩, ⟨(-71832624849675 : ℚ) / 1152921504606846976, (-24743973495909 : ℚ) / 1152921504606846976⟩, ⟨(-81136274584201 : ℚ) / 288230376151711744, (-308783995880261 : ℚ) / 1152921504606846976⟩], ![⟨(694495706007303 : ℚ) / 1152921504606846976, (104683057546733 : ℚ) / 144115188075855872⟩, ⟨(-177070526851747 : ℚ) / 1152921504606846976, (26098706401569 : ℚ) / 1152921504606846976⟩, ⟨(-643120119458841 : ℚ) / 576460752303423488, (-1185695333204415 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg7Trace.Q1.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
