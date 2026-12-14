/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState21
import ABCFlow.N0ReturnData.Q2TangentState20
import ABCFlow.N0ReturnTrace.Q2Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(625796533955 : ℚ) / 288230376151711744, (709909557207 : ℚ) / 288230376151711744⟩, ⟨(-341859138297 : ℚ) / 1152921504606846976, (-322367779309 : ℚ) / 1152921504606846976⟩, ⟨(2662032517763 : ℚ) / 1152921504606846976, (365357052645 : ℚ) / 144115188075855872⟩], ![⟨(-18312559755085 : ℚ) / 288230376151711744, (-15385394049777 : ℚ) / 288230376151711744⟩, ⟨(-270716144571745 : ℚ) / 576460752303423488, (-256823081577833 : ℚ) / 576460752303423488⟩, ⟨(-63257596858881 : ℚ) / 144115188075855872, (-29938768923425 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.N0ReturnTrace.Q2.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
