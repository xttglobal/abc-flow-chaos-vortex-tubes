/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState105
import ABCFlow.Leg6Data.Q0TangentState104
import ABCFlow.Leg6Trace.Q0Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-106375974889851 : ℚ) / 1152921504606846976, (-90932094301697 : ℚ) / 1152921504606846976⟩, ⟨(1528100306875 : ℚ) / 576460752303423488, (8399639387981 : ℚ) / 576460752303423488⟩, ⟨(-120041373674381 : ℚ) / 1152921504606846976, (-27909684212483 : ℚ) / 288230376151711744⟩], ![⟨(363954528216813 : ℚ) / 1152921504606846976, (432497394475935 : ℚ) / 1152921504606846976⟩, ⟨(-1132140912781405 : ℚ) / 1152921504606846976, (-138380430397875 : ℚ) / 144115188075855872⟩, ⟨(-571340731293451 : ℚ) / 1152921504606846976, (-482112071439773 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg6Trace.Q0.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
