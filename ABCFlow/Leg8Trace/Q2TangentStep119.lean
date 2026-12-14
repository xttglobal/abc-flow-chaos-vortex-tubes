/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState120
import ABCFlow.Leg8Data.Q2TangentState119
import ABCFlow.Leg8Trace.Q2Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(12700845312919 : ℚ) / 72057594037927936, (60679401173525 : ℚ) / 288230376151711744⟩, ⟨(4058459470021 : ℚ) / 288230376151711744, (33319227524725 : ℚ) / 576460752303423488⟩, ⟨(-175918362973387 : ℚ) / 576460752303423488, (-80229253160407 : ℚ) / 288230376151711744⟩], ![⟨(53224530336171 : ℚ) / 72057594037927936, (1023065769797659 : ℚ) / 1152921504606846976⟩, ⟨(179887218003499 : ℚ) / 1152921504606846976, (195246449920087 : ℚ) / 576460752303423488⟩, ⟨(-173975970081681 : ℚ) / 144115188075855872, (-1233800136614759 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg8Trace.Q2.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
