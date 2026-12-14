/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState107
import ABCFlow.Leg3Data.Q1TangentState106
import ABCFlow.Leg3Trace.Q1Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-63251876520093 : ℚ) / 1152921504606846976, (-38982355267991 : ℚ) / 1152921504606846976⟩, ⟨(-246521377794375 : ℚ) / 576460752303423488, (-423319819523027 : ℚ) / 1152921504606846976⟩, ⟨(-543071053594325 : ℚ) / 1152921504606846976, (-470813724485121 : ℚ) / 1152921504606846976⟩], ![⟨(-144445626332223 : ℚ) / 1152921504606846976, (-21100611890217 : ℚ) / 576460752303423488⟩, ⟨(-504931811991905 : ℚ) / 288230376151711744, (-1724914101385329 : ℚ) / 1152921504606846976⟩, ⟨(-1076122975235347 : ℚ) / 576460752303423488, (-464166308650891 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.Leg3Trace.Q1.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
