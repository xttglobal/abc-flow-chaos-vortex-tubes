/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState76
import ABCFlow.Leg6Data.Q3TangentState75
import ABCFlow.Leg6Trace.Q3Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(-51305947736231 : ℚ) / 1152921504606846976, (-21505248235563 : ℚ) / 576460752303423488⟩, ⟨(-80226319326775 : ℚ) / 1152921504606846976, (-36563501625021 : ℚ) / 576460752303423488⟩, ⟨(1614675720857 : ℚ) / 576460752303423488, (13892954990729 : ℚ) / 1152921504606846976⟩], ![⟨(-52727765237703 : ℚ) / 144115188075855872, (-85825530979673 : ℚ) / 288230376151711744⟩, ⟨(-944303278627789 : ℚ) / 1152921504606846976, (-886784055136337 : ℚ) / 1152921504606846976⟩, ⟨(-104184209181239 : ℚ) / 1152921504606846976, (13163567290549 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg6Trace.Q3.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
