/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState95
import ABCFlow.Leg4Data.Q1TangentState94
import ABCFlow.Leg4Trace.Q1Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-160640215590975 : ℚ) / 1152921504606846976, (-125601066035811 : ℚ) / 1152921504606846976⟩, ⟨(-257155307427927 : ℚ) / 288230376151711744, (-231848300033383 : ℚ) / 288230376151711744⟩, ⟨(-1058362917587203 : ℚ) / 1152921504606846976, (-480220906890199 : ℚ) / 576460752303423488⟩], ![⟨(-35757053905795 : ℚ) / 72057594037927936, (-57404831171517 : ℚ) / 144115188075855872⟩, ⟨(-55861775959971 : ℚ) / 18014398509481984, (-3209527269732357 : ℚ) / 1152921504606846976⟩, ⟨(-1769668333099551 : ℚ) / 576460752303423488, (-1587903421685131 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg4Trace.Q1.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
