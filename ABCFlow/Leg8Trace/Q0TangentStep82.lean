/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState83
import ABCFlow.Leg8Data.Q0TangentState82
import ABCFlow.Leg8Trace.Q0Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(53503740292667 : ℚ) / 576460752303423488, (121752635679773 : ℚ) / 1152921504606846976⟩, ⟨(-39985125724127 : ℚ) / 144115188075855872, (-288977902565695 : ℚ) / 1152921504606846976⟩, ⟨(-361229116840227 : ℚ) / 1152921504606846976, (-159651785163251 : ℚ) / 576460752303423488⟩], ![⟨(293942522822567 : ℚ) / 1152921504606846976, (89272211032045 : ℚ) / 288230376151711744⟩, ⟨(-1211085592593933 : ℚ) / 1152921504606846976, (-1117925878333823 : ℚ) / 1152921504606846976⟩, ⟨(-518131401365227 : ℚ) / 576460752303423488, (-109668530827881 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg8Trace.Q0.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
