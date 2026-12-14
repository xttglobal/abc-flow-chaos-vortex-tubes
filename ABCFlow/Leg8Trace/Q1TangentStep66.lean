/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState67
import ABCFlow.Leg8Data.Q1TangentState66
import ABCFlow.Leg8Trace.Q1Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(547497682587645 : ℚ) / 1152921504606846976, (609767070602765 : ℚ) / 1152921504606846976⟩, ⟨(-585093687266647 : ℚ) / 1152921504606846976, (-131796134808291 : ℚ) / 288230376151711744⟩, ⟨(176652984323153 : ℚ) / 576460752303423488, (419807931725085 : ℚ) / 1152921504606846976⟩], ![⟨(2704505653472495 : ℚ) / 1152921504606846976, (3058412411094929 : ℚ) / 1152921504606846976⟩, ⟨(-3315138126075521 : ℚ) / 1152921504606846976, (-1484627493806659 : ℚ) / 576460752303423488⟩, ⟨(2159985226172509 : ℚ) / 1152921504606846976, (2490973622055081 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg8Trace.Q1.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
