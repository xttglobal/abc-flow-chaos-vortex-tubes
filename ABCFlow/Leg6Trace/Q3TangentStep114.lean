/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState115
import ABCFlow.Leg6Data.Q3TangentState114
import ABCFlow.Leg6Trace.Q3Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(-496539974975885 : ℚ) / 1152921504606846976, (-833310631941 : ℚ) / 2251799813685248⟩, ⟨(37990529968461 : ℚ) / 144115188075855872, (92230145201161 : ℚ) / 288230376151711744⟩, ⟨(-193983586020165 : ℚ) / 576460752303423488, (-84104835128953 : ℚ) / 288230376151711744⟩], ![⟨(1854982547214019 : ℚ) / 1152921504606846976, (2177812530905891 : ℚ) / 1152921504606846976⟩, ⟨(-2415291445068083 : ℚ) / 1152921504606846976, (-2132787238721267 : ℚ) / 1152921504606846976⟩, ⟨(1045047664073411 : ℚ) / 1152921504606846976, (42469360688573 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg6Trace.Q3.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
