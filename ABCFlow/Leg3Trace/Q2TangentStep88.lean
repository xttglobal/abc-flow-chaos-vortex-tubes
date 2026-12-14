/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState89
import ABCFlow.Leg3Data.Q2TangentState88
import ABCFlow.Leg3Trace.Q2Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(-9782544098619 : ℚ) / 576460752303423488, (5468245633395 : ℚ) / 1152921504606846976⟩, ⟨(-547091958442473 : ℚ) / 1152921504606846976, (-479595101804189 : ℚ) / 1152921504606846976⟩, ⟨(-146984387547817 : ℚ) / 288230376151711744, (-65441639424489 : ℚ) / 144115188075855872⟩], ![⟨(-74057572347503 : ℚ) / 576460752303423488, (-25431389353583 : ℚ) / 576460752303423488⟩, ⟨(-2290392421410631 : ℚ) / 1152921504606846976, (-2013462905739005 : ℚ) / 1152921504606846976⟩, ⟨(-2254015483204967 : ℚ) / 1152921504606846976, (-246960832761573 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg3Trace.Q2.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
