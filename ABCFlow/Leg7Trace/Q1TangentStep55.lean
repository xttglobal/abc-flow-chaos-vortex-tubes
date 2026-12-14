/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState56
import ABCFlow.Leg7Data.Q1TangentState55
import ABCFlow.Leg7Trace.Q1Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(11727472077907 : ℚ) / 36028797018963968, (108449790143121 : ℚ) / 288230376151711744⟩, ⟨(-361172561319581 : ℚ) / 1152921504606846976, (-306634866345701 : ℚ) / 1152921504606846976⟩, ⟨(70535256584661 : ℚ) / 288230376151711744, (328711165133409 : ℚ) / 1152921504606846976⟩], ![⟨(993375393037153 : ℚ) / 576460752303423488, (36088848808455 : ℚ) / 18014398509481984⟩, ⟨(-1208299082819747 : ℚ) / 576460752303423488, (-1062612054812645 : ℚ) / 576460752303423488⟩, ⟨(640581280144569 : ℚ) / 576460752303423488, (792965820064595 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg7Trace.Q1.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
