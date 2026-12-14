/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState11
import ABCFlow.Leg6Data.Q1TangentState10
import ABCFlow.Leg6Trace.Q1Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(-245090058163 : ℚ) / 18014398509481984, (-7572706496181 : ℚ) / 576460752303423488⟩, ⟨(-13512361714549 : ℚ) / 1152921504606846976, (-12396126714903 : ℚ) / 1152921504606846976⟩, ⟨(337590003891 : ℚ) / 288230376151711744, (1446075174157 : ℚ) / 1152921504606846976⟩], ![⟨(-53538335718207 : ℚ) / 1152921504606846976, (-5571382784929 : ℚ) / 144115188075855872⟩, ⟨(139256658892397 : ℚ) / 1152921504606846976, (18799005986419 : ℚ) / 144115188075855872⟩, ⟨(37926130609477 : ℚ) / 288230376151711744, (2716465638333 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg6Trace.Q1.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
