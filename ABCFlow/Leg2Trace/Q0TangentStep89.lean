/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState90
import ABCFlow.Leg2Data.Q0TangentState89
import ABCFlow.Leg2Trace.Q0Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-54720734183695 : ℚ) / 1152921504606846976, (-24789176650543 : ℚ) / 1152921504606846976⟩, ⟨(-668392855119317 : ℚ) / 1152921504606846976, (-293824933318319 : ℚ) / 576460752303423488⟩, ⟨(-706977251452479 : ℚ) / 1152921504606846976, (-630411765136985 : ℚ) / 1152921504606846976⟩], ![⟨(-269354579556043 : ℚ) / 1152921504606846976, (-81233194398653 : ℚ) / 576460752303423488⟩, ⟨(-2619387386356995 : ℚ) / 1152921504606846976, (-144076062903125 : ℚ) / 72057594037927936⟩, ⟨(-644195277587157 : ℚ) / 288230376151711744, (-1133028732874065 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg2Trace.Q0.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
