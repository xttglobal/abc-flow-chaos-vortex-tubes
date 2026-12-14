/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState58
import ABCFlow.Leg2Data.Q1TangentState57
import ABCFlow.Leg2Trace.Q1Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(14567732310419 : ℚ) / 36028797018963968, (521880316341471 : ℚ) / 1152921504606846976⟩, ⟨(-229294417788261 : ℚ) / 576460752303423488, (-403070224445919 : ℚ) / 1152921504606846976⟩, ⟨(357830765063907 : ℚ) / 1152921504606846976, (402405480666369 : ℚ) / 1152921504606846976⟩], ![⟨(2736158125552303 : ℚ) / 1152921504606846976, (3075737766221879 : ℚ) / 1152921504606846976⟩, ⟨(-6128907233311 : ℚ) / 2251799813685248, (-2804800436620167 : ℚ) / 1152921504606846976⟩, ⟨(2054945806739913 : ℚ) / 1152921504606846976, (2374530158524563 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.Leg2Trace.Q1.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
