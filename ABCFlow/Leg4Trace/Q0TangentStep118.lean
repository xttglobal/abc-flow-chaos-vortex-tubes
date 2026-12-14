/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState119
import ABCFlow.Leg4Data.Q0TangentState118
import ABCFlow.Leg4Trace.Q0Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(131805355858451 : ℚ) / 1152921504606846976, (158522161921135 : ℚ) / 1152921504606846976⟩, ⟨(-1291836048313 : ℚ) / 18014398509481984, (-5083885911211 : ℚ) / 144115188075855872⟩, ⟨(-148267029198681 : ℚ) / 576460752303423488, (-286677722703197 : ℚ) / 1152921504606846976⟩], ![⟨(279683452222601 : ℚ) / 576460752303423488, (336870374938499 : ℚ) / 576460752303423488⟩, ⟨(-113264582740053 : ℚ) / 576460752303423488, (-26875127289757 : ℚ) / 576460752303423488⟩, ⟨(-559145830516385 : ℚ) / 576460752303423488, (-524879645097883 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg4Trace.Q0.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
