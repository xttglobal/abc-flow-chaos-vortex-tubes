/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState94
import ABCFlow.Leg7Data.Q1TangentState93
import ABCFlow.Leg7Trace.Q1Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-22562102278245 : ℚ) / 144115188075855872, (-34826451190915 : ℚ) / 288230376151711744⟩, ⟨(-1129084525251799 : ℚ) / 1152921504606846976, (-1016233779530175 : ℚ) / 1152921504606846976⟩, ⟨(-72832461178751 : ℚ) / 72057594037927936, (-263900073895935 : ℚ) / 288230376151711744⟩], ![⟨(-668356124798549 : ℚ) / 1152921504606846976, (-266866535900203 : ℚ) / 576460752303423488⟩, ⟨(-4032614874027163 : ℚ) / 1152921504606846976, (-3617729049289179 : ℚ) / 1152921504606846976⟩, ⟨(-248575224501247 : ℚ) / 72057594037927936, (-1781110917445673 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg7Trace.Q1.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
