/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState16
import ABCFlow.Leg7Data.Q2TangentState15
import ABCFlow.Leg7Trace.Q2Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(610846931481 : ℚ) / 576460752303423488, (722247334129 : ℚ) / 576460752303423488⟩, ⟨(-43753489065 : ℚ) / 72057594037927936, (-288328685363 : ℚ) / 576460752303423488⟩, ⟨(1729886146541 : ℚ) / 1152921504606846976, (1862711215065 : ℚ) / 1152921504606846976⟩], ![⟨(-36288407642137 : ℚ) / 288230376151711744, (-125685646212495 : ℚ) / 1152921504606846976⟩, ⟨(-407786050110409 : ℚ) / 1152921504606846976, (-189683491771021 : ℚ) / 576460752303423488⟩, ⟨(-382647850247023 : ℚ) / 1152921504606846976, (-177114859692213 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg7Trace.Q2.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
