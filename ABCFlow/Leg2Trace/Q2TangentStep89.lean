/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState90
import ABCFlow.Leg2Data.Q2TangentState89
import ABCFlow.Leg2Trace.Q2Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-54282297300839 : ℚ) / 1152921504606846976, (-12170837576783 : ℚ) / 576460752303423488⟩, ⟨(-668162146034155 : ℚ) / 1152921504606846976, (-9178091615095 : ℚ) / 18014398509481984⟩, ⟨(-353437433127183 : ℚ) / 576460752303423488, (-630291355368341 : ℚ) / 1152921504606846976⟩], ![⟨(-269663068699311 : ℚ) / 1152921504606846976, (-161778435272145 : ℚ) / 1152921504606846976⟩, ⟨(-2639304795298329 : ℚ) / 1152921504606846976, (-580640381362943 : ℚ) / 288230376151711744⟩, ⟨(-2597842776844165 : ℚ) / 1152921504606846976, (-1142319686421449 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg2Trace.Q2.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
