/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState4
import ABCFlow.Leg2Data.Q2TangentState3
import ABCFlow.Leg2Trace.Q2Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-173632657753 : ℚ) / 288230376151711744, (-322760723929 : ℚ) / 576460752303423488⟩, ⟨(-945583259449 : ℚ) / 576460752303423488, (-1825128049393 : ℚ) / 1152921504606846976⟩, ⟨(151823997745 : ℚ) / 288230376151711744, (803970078531 : ℚ) / 1152921504606846976⟩], ![⟨(-377657051057023 : ℚ) / 1152921504606846976, (-186773305195761 : ℚ) / 576460752303423488⟩, ⟨(-10606536025067 : ℚ) / 1152921504606846976, (19022850784861 : ℚ) / 576460752303423488⟩, ⟨(-27619934699579 : ℚ) / 576460752303423488, (-9793594634663 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg2Trace.Q2.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
