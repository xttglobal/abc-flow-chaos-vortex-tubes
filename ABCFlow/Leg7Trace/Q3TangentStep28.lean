/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState29
import ABCFlow.Leg7Data.Q3TangentState28
import ABCFlow.Leg7Trace.Q3Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(3383061070511 : ℚ) / 576460752303423488, (3853586822221 : ℚ) / 576460752303423488⟩, ⟨(-484789771539 : ℚ) / 288230376151711744, (-1517561358787 : ℚ) / 1152921504606846976⟩, ⟨(2857834557969 : ℚ) / 576460752303423488, (1585011926043 : ℚ) / 288230376151711744⟩], ![⟨(-2337802518083 : ℚ) / 576460752303423488, (1590122407723 : ℚ) / 576460752303423488⟩, ⟨(-777968210979095 : ℚ) / 1152921504606846976, (-376332293507275 : ℚ) / 576460752303423488⟩, ⟨(-362235539730391 : ℚ) / 576460752303423488, (-703339800973013 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg7Trace.Q3.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
