/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState171
import ABCFlow.Leg6Data.Q1TangentState170
import ABCFlow.Leg6Trace.Q1Step170

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step170 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step170
  inputBox := box170
  outputBox := box171
  tubeBox := ![![⟨(-13072372582677 : ℚ) / 576460752303423488, (3843869896105 : ℚ) / 576460752303423488⟩, ⟨(248917371842507 : ℚ) / 576460752303423488, (294388385823383 : ℚ) / 576460752303423488⟩, ⟨(576295777794677 : ℚ) / 1152921504606846976, (665637558678001 : ℚ) / 1152921504606846976⟩], ![⟨(100241991745703 : ℚ) / 576460752303423488, (4560252900247 : ℚ) / 18014398509481984⟩, ⟨(-1535604236337235 : ℚ) / 1152921504606846976, (-318924411397229 : ℚ) / 288230376151711744⟩, ⟨(-1591579603903057 : ℚ) / 1152921504606846976, (-1354965540877349 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step170_accepted : step170.check = true := by
  apply step170.check_of_parts ABCFlow.Leg6Trace.Q1.step170_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
