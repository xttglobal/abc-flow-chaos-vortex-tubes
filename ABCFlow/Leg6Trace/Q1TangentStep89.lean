/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState90
import ABCFlow.Leg6Data.Q1TangentState89
import ABCFlow.Leg6Trace.Q1Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-995772494141 : ℚ) / 72057594037927936, (-15113922725109 : ℚ) / 1152921504606846976⟩, ⟨(-15157774559693 : ℚ) / 288230376151711744, (-7544260470799 : ℚ) / 144115188075855872⟩, ⟨(-67975301090205 : ℚ) / 1152921504606846976, (-4050895600467 : ℚ) / 72057594037927936⟩], ![⟨(4384282438027 : ℚ) / 1152921504606846976, (256499451631 : ℚ) / 18014398509481984⟩, ⟨(-1000694499936965 : ℚ) / 1152921504606846976, (-244461726997075 : ℚ) / 288230376151711744⟩, ⟨(-452708405541647 : ℚ) / 576460752303423488, (-13654447517879 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg6Trace.Q1.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
