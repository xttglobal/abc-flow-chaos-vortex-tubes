/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState4
import ABCFlow.Leg6Data.Q2TangentState3
import ABCFlow.Leg6Trace.Q2Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-12666584101359 : ℚ) / 1152921504606846976, (-12469816375277 : ℚ) / 1152921504606846976⟩, ⟨(-5436016739297 : ℚ) / 1152921504606846976, (-4069040524701 : ℚ) / 1152921504606846976⟩, ⟨(103426873331 : ℚ) / 144115188075855872, (1081787727499 : ℚ) / 1152921504606846976⟩], ![⟨(-2157235947537 : ℚ) / 288230376151711744, (-1302959431631 : ℚ) / 288230376151711744⟩, ⟨(105021550080075 : ℚ) / 1152921504606846976, (53249538622685 : ℚ) / 576460752303423488⟩, ⟨(19607346139087 : ℚ) / 576460752303423488, (26365108528061 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg6Trace.Q2.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
