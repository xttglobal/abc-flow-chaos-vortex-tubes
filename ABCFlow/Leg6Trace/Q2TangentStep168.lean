/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState169
import ABCFlow.Leg6Data.Q2TangentState168
import ABCFlow.Leg6Trace.Q2Step168

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step168 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step168
  inputBox := box168
  outputBox := box169
  tubeBox := ![![⟨(15123345190629 : ℚ) / 576460752303423488, (8827843641513 : ℚ) / 144115188075855872⟩, ⟨(325410880433381 : ℚ) / 576460752303423488, (382517522974809 : ℚ) / 576460752303423488⟩, ⟨(722012652202509 : ℚ) / 1152921504606846976, (210202443931363 : ℚ) / 288230376151711744⟩], ![⟨(47752116945197 : ℚ) / 1152921504606846976, (39796739571283 : ℚ) / 288230376151711744⟩, ⟨(-1988450746988377 : ℚ) / 1152921504606846976, (-1669559828187113 : ℚ) / 1152921504606846976⟩, ⟨(-1000841836505009 : ℚ) / 576460752303423488, (-1686571513992945 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step168_accepted : step168.check = true := by
  apply step168.check_of_parts ABCFlow.Leg6Trace.Q2.step168_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
