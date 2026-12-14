/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState89
import ABCFlow.Leg7Data.Q2TangentState88
import ABCFlow.Leg7Trace.Q2Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(3674343176485 : ℚ) / 1152921504606846976, (513154970803 : ℚ) / 18014398509481984⟩, ⟨(-625280945568035 : ℚ) / 1152921504606846976, (-273868803693777 : ℚ) / 576460752303423488⟩, ⟨(-340380749865079 : ℚ) / 576460752303423488, (-151422885162655 : ℚ) / 288230376151711744⟩], ![⟨(-18531547008085 : ℚ) / 288230376151711744, (13860304322435 : ℚ) / 576460752303423488⟩, ⟨(-2305941385537237 : ℚ) / 1152921504606846976, (-2027469804098191 : ℚ) / 1152921504606846976⟩, ⟨(-1129504121294023 : ℚ) / 576460752303423488, (-246539885268665 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg7Trace.Q2.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
