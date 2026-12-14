/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState102
import ABCFlow.Leg2Data.Q2TangentState101
import ABCFlow.Leg2Trace.Q2Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-47605367413885 : ℚ) / 288230376151711744, (-163501798324161 : ℚ) / 1152921504606846976⟩, ⟨(-910615526410881 : ℚ) / 1152921504606846976, (-407899779874219 : ℚ) / 576460752303423488⟩, ⟨(-973041531811703 : ℚ) / 1152921504606846976, (-219372857542339 : ℚ) / 288230376151711744⟩], ![⟨(-320521471055575 : ℚ) / 576460752303423488, (-524477149469221 : ℚ) / 1152921504606846976⟩, ⟨(-3539260621061343 : ℚ) / 1152921504606846976, (-789163646196851 : ℚ) / 288230376151711744⟩, ⟨(-1834745300998915 : ℚ) / 576460752303423488, (-1644622266474987 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg2Trace.Q2.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
