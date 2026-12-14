/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState189
import ABCFlow.Leg6Data.Q1TangentState188
import ABCFlow.Leg6Trace.Q1Step188

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step188 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step188
  inputBox := box188
  outputBox := box189
  tubeBox := ![![⟨(-454970029508937 : ℚ) / 576460752303423488, (-212417223729029 : ℚ) / 288230376151711744⟩, ⟨(-700071640235837 : ℚ) / 1152921504606846976, (-648308781804313 : ℚ) / 1152921504606846976⟩, ⟨(469151503620451 : ℚ) / 576460752303423488, (125429731741049 : ℚ) / 144115188075855872⟩], ![⟨(2678309806054235 : ℚ) / 1152921504606846976, (2971093403126029 : ℚ) / 1152921504606846976⟩, ⟨(2147636159049949 : ℚ) / 1152921504606846976, (2395694850196891 : ℚ) / 1152921504606846976⟩, ⟨(-1623569491787369 : ℚ) / 576460752303423488, (-731501294212395 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step188_accepted : step188.check = true := by
  apply step188.check_of_parts ABCFlow.Leg6Trace.Q1.step188_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
