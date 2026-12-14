/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState96
import ABCFlow.Leg2Data.Q0TangentState95
import ABCFlow.Leg2Trace.Q0Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-113588144811681 : ℚ) / 576460752303423488, (-50209085661371 : ℚ) / 288230376151711744⟩, ⟨(-281248831050607 : ℚ) / 288230376151711744, (-1056257493441575 : ℚ) / 1152921504606846976⟩, ⟨(-581705394521011 : ℚ) / 576460752303423488, (-545780591621317 : ℚ) / 576460752303423488⟩], ![⟨(-843333791050547 : ℚ) / 1152921504606846976, (-47147565823615 : ℚ) / 72057594037927936⟩, ⟨(-270641346737933 : ℚ) / 72057594037927936, (-2024809359898019 : ℚ) / 576460752303423488⟩, ⟨(-4339642750220739 : ℚ) / 1152921504606846976, (-2019506355776503 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg2Trace.Q0.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
