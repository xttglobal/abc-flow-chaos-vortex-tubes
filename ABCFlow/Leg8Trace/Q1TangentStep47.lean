/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState48
import ABCFlow.Leg8Data.Q1TangentState47
import ABCFlow.Leg8Trace.Q1Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(119485502230305 : ℚ) / 1152921504606846976, (140100622007363 : ℚ) / 1152921504606846976⟩, ⟨(-25146844513565 : ℚ) / 288230376151711744, (-20921605590639 : ℚ) / 288230376151711744⟩, ⟨(84275629504463 : ℚ) / 1152921504606846976, (99748679242987 : ℚ) / 1152921504606846976⟩], ![⟨(586948569893825 : ℚ) / 1152921504606846976, (173729029045787 : ℚ) / 288230376151711744⟩, ⟨(-524510344115711 : ℚ) / 576460752303423488, (-490443181254845 : ℚ) / 576460752303423488⟩, ⟨(-26598024273269 : ℚ) / 576460752303423488, (3876367197509 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg8Trace.Q1.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
