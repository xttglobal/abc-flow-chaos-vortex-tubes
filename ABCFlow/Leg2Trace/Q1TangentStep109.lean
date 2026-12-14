/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState110
import ABCFlow.Leg2Data.Q1TangentState109
import ABCFlow.Leg2Trace.Q1Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-1765053702269 : ℚ) / 1152921504606846976, (17920032673059 : ℚ) / 1152921504606846976⟩, ⟨(-85450552127263 : ℚ) / 288230376151711744, (-18140551396477 : ℚ) / 72057594037927936⟩, ⟨(-397025036998429 : ℚ) / 1152921504606846976, (-87039118671595 : ℚ) / 288230376151711744⟩], ![⟨(105601064311291 : ℚ) / 1152921504606846976, (45699671070455 : ℚ) / 288230376151711744⟩, ⟨(-1328890218661167 : ℚ) / 1152921504606846976, (-139622426202929 : ℚ) / 144115188075855872⟩, ⟨(-23633454882187 : ℚ) / 18014398509481984, (-82831239709479 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg2Trace.Q1.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
