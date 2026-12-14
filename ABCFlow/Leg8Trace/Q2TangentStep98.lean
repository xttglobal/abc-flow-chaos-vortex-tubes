/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState99
import ABCFlow.Leg8Data.Q2TangentState98
import ABCFlow.Leg8Trace.Q2Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-271233728404851 : ℚ) / 1152921504606846976, (-260858601915867 : ℚ) / 1152921504606846976⟩, ⟨(-1280186616326475 : ℚ) / 1152921504606846976, (-152522768026437 : ℚ) / 144115188075855872⟩, ⟨(-334755822761151 : ℚ) / 288230376151711744, (-1285707089204017 : ℚ) / 1152921504606846976⟩], ![⟨(-861371290030837 : ℚ) / 1152921504606846976, (-100674027809351 : ℚ) / 144115188075855872⟩, ⟨(-1089676076714679 : ℚ) / 288230376151711744, (-2066169819368737 : ℚ) / 576460752303423488⟩, ⟨(-553596699367923 : ℚ) / 144115188075855872, (-4229297248532139 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg8Trace.Q2.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
