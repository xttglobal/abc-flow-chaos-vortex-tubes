/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState26
import ABCFlow.Leg8Data.Q3TangentState25
import ABCFlow.Leg8Trace.Q3Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(4962890819483 : ℚ) / 1152921504606846976, (352218652785 : ℚ) / 72057594037927936⟩, ⟨(-251734157853 : ℚ) / 288230376151711744, (-387368099487 : ℚ) / 576460752303423488⟩, ⟨(1138599090381 : ℚ) / 288230376151711744, (2515049651559 : ℚ) / 576460752303423488⟩], ![⟨(-27086365660931 : ℚ) / 1152921504606846976, (-18989663685643 : ℚ) / 1152921504606846976⟩, ⟨(-674084143708699 : ℚ) / 1152921504606846976, (-162089903342943 : ℚ) / 288230376151711744⟩, ⟨(-628918042011041 : ℚ) / 1152921504606846976, (-605632678316315 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.Leg8Trace.Q3.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
