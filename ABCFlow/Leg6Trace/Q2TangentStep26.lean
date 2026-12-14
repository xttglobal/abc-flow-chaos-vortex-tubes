/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState27
import ABCFlow.Leg6Data.Q2TangentState26
import ABCFlow.Leg6Trace.Q2Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(-7793646816187 : ℚ) / 1152921504606846976, (-5026736338503 : ℚ) / 1152921504606846976⟩, ⟨(-39231887940157 : ℚ) / 1152921504606846976, (-36990043458969 : ℚ) / 1152921504606846976⟩, ⟨(-17045740959659 : ℚ) / 1152921504606846976, (-7413421499429 : ℚ) / 576460752303423488⟩], ![⟨(-19440242298031 : ℚ) / 72057594037927936, (-74228696324065 : ℚ) / 288230376151711744⟩, ⟨(222748043121099 : ℚ) / 288230376151711744, (493640152786435 : ℚ) / 576460752303423488⟩, ⟨(276034030351325 : ℚ) / 288230376151711744, (1208335108416717 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg6Trace.Q2.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
