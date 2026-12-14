/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState155
import ABCFlow.Leg6Data.Q1TangentState154
import ABCFlow.Leg6Trace.Q1Step154

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step154 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step154
  inputBox := box154
  outputBox := box155
  tubeBox := ![![⟨(263465212072609 : ℚ) / 1152921504606846976, (160902726944031 : ℚ) / 576460752303423488⟩, ⟨(1656152891008181 : ℚ) / 1152921504606846976, (911378718183531 : ℚ) / 576460752303423488⟩, ⟨(429776630709159 : ℚ) / 288230376151711744, (470910408144495 : ℚ) / 288230376151711744⟩], ![⟨(-831037544162697 : ℚ) / 1152921504606846976, (-21965441304005 : ℚ) / 36028797018963968⟩, ⟨(-574752288912613 : ℚ) / 144115188075855872, (-1032603092341393 : ℚ) / 288230376151711744⟩, ⟨(-4443672360187241 : ℚ) / 1152921504606846976, (-991443094461393 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step154_accepted : step154.check = true := by
  apply step154.check_of_parts ABCFlow.Leg6Trace.Q1.step154_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
