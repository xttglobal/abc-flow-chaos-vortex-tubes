/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState75
import ABCFlow.Leg6Data.Q1TangentState74
import ABCFlow.Leg6Trace.Q1Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(-59360550750967 : ℚ) / 1152921504606846976, (-24988812568557 : ℚ) / 576460752303423488⟩, ⟨(-87101312155075 : ℚ) / 1152921504606846976, (-78703155934851 : ℚ) / 1152921504606846976⟩, ⟨(6312321493853 : ℚ) / 576460752303423488, (24312453980221 : ℚ) / 1152921504606846976⟩], ![⟨(-7748115114555 : ℚ) / 18014398509481984, (-407679086845743 : ℚ) / 1152921504606846976⟩, ⟨(-997189968906353 : ℚ) / 1152921504606846976, (-463360973511151 : ℚ) / 576460752303423488⟩, ⟨(-100713492147 : ℚ) / 144115188075855872, (63338500986015 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg6Trace.Q1.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
