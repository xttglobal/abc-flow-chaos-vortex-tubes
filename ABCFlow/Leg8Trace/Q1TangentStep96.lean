/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState97
import ABCFlow.Leg8Data.Q1TangentState96
import ABCFlow.Leg8Trace.Q1Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-34230558290127 : ℚ) / 144115188075855872, (-250335462915499 : ℚ) / 1152921504606846976⟩, ⟨(-164242436112117 : ℚ) / 144115188075855872, (-1258617466338849 : ℚ) / 1152921504606846976⟩, ⟨(-682551569977707 : ℚ) / 576460752303423488, (-325980039423023 : ℚ) / 288230376151711744⟩], ![⟨(-881822943401791 : ℚ) / 1152921504606846976, (-814240581617523 : ℚ) / 1152921504606846976⟩, ⟨(-4455132150034493 : ℚ) / 1152921504606846976, (-66379699838849 : ℚ) / 18014398509481984⟩, ⟨(-4493372813370413 : ℚ) / 1152921504606846976, (-4259193806357781 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg8Trace.Q1.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
