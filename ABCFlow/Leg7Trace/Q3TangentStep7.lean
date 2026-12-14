/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState8
import ABCFlow.Leg7Data.Q3TangentState7
import ABCFlow.Leg7Trace.Q3Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-193235465675 : ℚ) / 576460752303423488, (-213463231869 : ℚ) / 1152921504606846976⟩, ⟨(-949889155437 : ℚ) / 576460752303423488, (-882186294247 : ℚ) / 576460752303423488⟩, ⟨(1200654272105 : ℚ) / 1152921504606846976, (321685461369 : ℚ) / 288230376151711744⟩], ![⟨(-330511168203545 : ℚ) / 1152921504606846976, (-154017114539357 : ℚ) / 576460752303423488⟩, ⟨(-174229137727727 : ℚ) / 1152921504606846976, (-133976080136465 : ℚ) / 1152921504606846976⟩, ⟨(-154818543772889 : ℚ) / 1152921504606846976, (-1994335124473 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.Leg7Trace.Q3.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
