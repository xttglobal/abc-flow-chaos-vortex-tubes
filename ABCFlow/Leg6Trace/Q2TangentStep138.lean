/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState139
import ABCFlow.Leg6Data.Q2TangentState138
import ABCFlow.Leg6Trace.Q2Step138

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step138 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step138
  inputBox := box138
  outputBox := box139
  tubeBox := ![![⟨(-68715960939787 : ℚ) / 288230376151711744, (-249942063388221 : ℚ) / 1152921504606846976⟩, ⟨(328267987282583 : ℚ) / 1152921504606846976, (338193495159017 : ℚ) / 1152921504606846976⟩, ⟨(243769817826093 : ℚ) / 1152921504606846976, (298191483888245 : ℚ) / 1152921504606846976⟩], ![⟨(593021049967579 : ℚ) / 1152921504606846976, (723228431982033 : ℚ) / 1152921504606846976⟩, ⟨(-645359510575633 : ℚ) / 576460752303423488, (-1206226149836575 : ℚ) / 1152921504606846976⟩, ⟨(-316958910710665 : ℚ) / 1152921504606846976, (-123824369705553 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step138_accepted : step138.check = true := by
  apply step138.check_of_parts ABCFlow.Leg6Trace.Q2.step138_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
