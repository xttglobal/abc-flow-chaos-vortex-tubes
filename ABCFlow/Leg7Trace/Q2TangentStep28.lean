/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState29
import ABCFlow.Leg7Data.Q2TangentState28
import ABCFlow.Leg7Trace.Q2Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(6768031966735 : ℚ) / 1152921504606846976, (7709492800489 : ℚ) / 1152921504606846976⟩, ⟨(-1940630936427 : ℚ) / 1152921504606846976, (-379669090437 : ℚ) / 288230376151711744⟩, ⟨(5717032987705 : ℚ) / 1152921504606846976, (6341645435073 : ℚ) / 1152921504606846976⟩], ![⟨(-2387834884273 : ℚ) / 576460752303423488, (3067850191515 : ℚ) / 1152921504606846976⟩, ⟨(-777560576297443 : ℚ) / 1152921504606846976, (-752300108594875 : ℚ) / 1152921504606846976⟩, ⟨(-181039011439065 : ℚ) / 288230376151711744, (-351527336312379 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg7Trace.Q2.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
