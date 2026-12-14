/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState107
import ABCFlow.Leg2Data.Q0TangentState106
import ABCFlow.Leg2Trace.Q0Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-7888354004687 : ℚ) / 144115188075855872, (-18891311857913 : ℚ) / 576460752303423488⟩, ⟨(-126871456661289 : ℚ) / 288230376151711744, (-435388353327067 : ℚ) / 1152921504606846976⟩, ⟨(-139963951799601 : ℚ) / 288230376151711744, (-121300071370701 : ℚ) / 288230376151711744⟩], ![⟨(-64432089808989 : ℚ) / 576460752303423488, (-7004157734429 : ℚ) / 288230376151711744⟩, ⟨(-246152149079153 : ℚ) / 144115188075855872, (-840225621366797 : ℚ) / 576460752303423488⟩, ⟨(-2100866528478803 : ℚ) / 1152921504606846976, (-906068466716043 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.Leg2Trace.Q0.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
