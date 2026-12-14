/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState26
import ABCFlow.Leg6Data.Q2TangentState25
import ABCFlow.Leg6Trace.Q2Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(-2560510522643 : ℚ) / 288230376151711744, (-7764557213333 : ℚ) / 1152921504606846976⟩, ⟨(-9279591120361 : ℚ) / 288230376151711744, (-34887993290915 : ℚ) / 1152921504606846976⟩, ⟨(-14990497401239 : ℚ) / 1152921504606846976, (-3195655279381 : ℚ) / 288230376151711744⟩], ![⟨(-302805485458003 : ℚ) / 1152921504606846976, (-142311574780119 : ℚ) / 576460752303423488⟩, ⟨(200021983139839 : ℚ) / 288230376151711744, (447887481168569 : ℚ) / 576460752303423488⟩, ⟨(251582584395249 : ℚ) / 288230376151711744, (1110653877577789 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.Leg6Trace.Q2.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
