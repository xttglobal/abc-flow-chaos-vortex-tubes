/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState94
import ABCFlow.N0ReturnData.Q0TangentState93
import ABCFlow.N0ReturnTrace.Q0Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-195432408050479 : ℚ) / 1152921504606846976, (-159513969234241 : ℚ) / 1152921504606846976⟩, ⟨(-272347111394009 : ℚ) / 288230376151711744, (-991073001821159 : ℚ) / 1152921504606846976⟩, ⟨(-560989678730385 : ℚ) / 576460752303423488, (-256303878808931 : ℚ) / 288230376151711744⟩], ![⟨(-705432559410413 : ℚ) / 1152921504606846976, (-9194326839433 : ℚ) / 18014398509481984⟩, ⟨(-3922377970626959 : ℚ) / 1152921504606846976, (-3557802106952601 : ℚ) / 1152921504606846976⟩, ⟨(-1943316793353641 : ℚ) / 576460752303423488, (-1759043777340039 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.N0ReturnTrace.Q0.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
