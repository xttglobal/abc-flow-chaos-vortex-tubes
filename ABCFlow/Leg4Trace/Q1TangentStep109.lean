/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState110
import ABCFlow.Leg4Data.Q1TangentState109
import ABCFlow.Leg4Trace.Q1Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-37158284374957 : ℚ) / 1152921504606846976, (-12312989519879 : ℚ) / 1152921504606846976⟩, ⟨(-7544601565545 : ℚ) / 18014398509481984, (-412182312917277 : ℚ) / 1152921504606846976⟩, ⟨(-67573085445687 : ℚ) / 144115188075855872, (-469703780311491 : ℚ) / 1152921504606846976⟩], ![⟨(-15359806624443 : ℚ) / 576460752303423488, (58004457810379 : ℚ) / 1152921504606846976⟩, ⟨(-1681468816383661 : ℚ) / 1152921504606846976, (-355693271739721 : ℚ) / 288230376151711744⟩, ⟨(-57319773038501 : ℚ) / 36028797018963968, (-1584578726444971 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg4Trace.Q1.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
