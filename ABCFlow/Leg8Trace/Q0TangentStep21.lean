/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState22
import ABCFlow.Leg8Data.Q0TangentState21
import ABCFlow.Leg8Trace.Q0Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(753648712383 : ℚ) / 288230376151711744, (853796423785 : ℚ) / 288230376151711744⟩, ⟨(-402062905839 : ℚ) / 1152921504606846976, (-360360292667 : ℚ) / 1152921504606846976⟩, ⟨(3100422110105 : ℚ) / 1152921504606846976, (1704449311701 : ℚ) / 576460752303423488⟩], ![⟨(-3913759071805 : ℚ) / 72057594037927936, (-25998701885747 : ℚ) / 576460752303423488⟩, ⟨(-570173281058035 : ℚ) / 1152921504606846976, (-271108996630933 : ℚ) / 576460752303423488⟩, ⟨(-66746875466111 : ℚ) / 144115188075855872, (-507084583965699 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg8Trace.Q0.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
