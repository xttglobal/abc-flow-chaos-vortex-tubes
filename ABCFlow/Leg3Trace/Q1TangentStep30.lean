/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState31
import ABCFlow.Leg3Data.Q1TangentState30
import ABCFlow.Leg3Trace.Q1Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(121620167351 : ℚ) / 18014398509481984, (8920400327919 : ℚ) / 1152921504606846976⟩, ⟨(-719708633409 : ℚ) / 288230376151711744, (-568683156403 : ℚ) / 288230376151711744⟩, ⟨(6225692898245 : ℚ) / 1152921504606846976, (6954441543643 : ℚ) / 1152921504606846976⟩], ![⟨(11886574694829 : ℚ) / 1152921504606846976, (10512345322039 : ℚ) / 576460752303423488⟩, ⟨(-761263467327813 : ℚ) / 1152921504606846976, (-744694748040215 : ℚ) / 1152921504606846976⟩, ⟨(-345332876314815 : ℚ) / 576460752303423488, (-85026900938895 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.Leg3Trace.Q1.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
