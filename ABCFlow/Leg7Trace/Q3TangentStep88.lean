/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState89
import ABCFlow.Leg7Data.Q3TangentState88
import ABCFlow.Leg7Trace.Q3Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(3974858391839 : ℚ) / 1152921504606846976, (16569276105501 : ℚ) / 576460752303423488⟩, ⟨(-625112243161877 : ℚ) / 1152921504606846976, (-34224268389131 : ℚ) / 72057594037927936⟩, ⟨(-340337020585879 : ℚ) / 576460752303423488, (-151401926810037 : ℚ) / 288230376151711744⟩], ![⟨(-18286753898283 : ℚ) / 288230376151711744, (3649625211169 : ℚ) / 144115188075855872⟩, ⟨(-2315639625451123 : ℚ) / 1152921504606846976, (-1017991616388255 : ℚ) / 576460752303423488⟩, ⟨(-2269530072076903 : ℚ) / 1152921504606846976, (-1981604281846717 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg7Trace.Q3.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
