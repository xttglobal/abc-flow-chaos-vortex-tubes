/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState87
import ABCFlow.Leg6Data.Q1TangentState86
import ABCFlow.Leg6Trace.Q1Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(-14938230249445 : ℚ) / 1152921504606846976, (-14362272690145 : ℚ) / 1152921504606846976⟩, ⟨(-60062300102707 : ℚ) / 1152921504606846976, (-59612385162225 : ℚ) / 1152921504606846976⟩, ⟨(-29304937272817 : ℚ) / 576460752303423488, (-6834850647709 : ℚ) / 144115188075855872⟩], ![⟨(-8365404303651 : ℚ) / 288230376151711744, (-18154639868373 : ℚ) / 1152921504606846976⟩, ⟨(-468361606368377 : ℚ) / 576460752303423488, (-456619222885719 : ℚ) / 576460752303423488⟩, ⟨(-406994941264395 : ℚ) / 576460752303423488, (-384492964481589 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg6Trace.Q1.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
