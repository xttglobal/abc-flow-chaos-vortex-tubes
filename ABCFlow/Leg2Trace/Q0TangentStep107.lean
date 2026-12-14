/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState108
import ABCFlow.Leg2Data.Q0TangentState107
import ABCFlow.Leg2Trace.Q0Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-40854150739687 : ℚ) / 1152921504606846976, (-2188241594995 : ℚ) / 144115188075855872⟩, ⟨(-445646885193031 : ℚ) / 1152921504606846976, (-381152908029079 : ℚ) / 1152921504606846976⟩, ⟨(-124274552176983 : ℚ) / 288230376151711744, (-107833688044317 : ℚ) / 288230376151711744⟩], ![⟨(-43437396948473 : ℚ) / 1152921504606846976, (48697860726703 : ℚ) / 1152921504606846976⟩, ⟨(-864937900259565 : ℚ) / 576460752303423488, (-1470097837271187 : ℚ) / 1152921504606846976⟩, ⟨(-1869882923537211 : ℚ) / 1152921504606846976, (-1616492508045943 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.Leg2Trace.Q0.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
