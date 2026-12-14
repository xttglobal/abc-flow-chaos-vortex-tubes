/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState115
import ABCFlow.Leg6Data.Q1TangentState114
import ABCFlow.Leg6Trace.Q1Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(-497669732407987 : ℚ) / 1152921504606846976, (-427674448948011 : ℚ) / 1152921504606846976⟩, ⟨(304984059463537 : ℚ) / 1152921504606846976, (370105057027799 : ℚ) / 1152921504606846976⟩, ⟨(-388787442708719 : ℚ) / 1152921504606846976, (-168570159470511 : ℚ) / 576460752303423488⟩], ![⟨(115786177062861 : ℚ) / 72057594037927936, (1087378914273443 : ℚ) / 576460752303423488⟩, ⟨(-2411903002167019 : ℚ) / 1152921504606846976, (-532444553125423 : ℚ) / 288230376151711744⟩, ⟨(1045629078459629 : ℚ) / 1152921504606846976, (679505292853875 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg6Trace.Q1.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
