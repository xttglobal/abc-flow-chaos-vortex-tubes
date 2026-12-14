/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState46
import ABCFlow.Leg6Data.Q3TangentState45
import ABCFlow.Leg6Trace.Q3Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(9432890778799 : ℚ) / 1152921504606846976, (11138125665699 : ℚ) / 1152921504606846976⟩, ⟨(-23707996485465 : ℚ) / 1152921504606846976, (-11569866198519 : ℚ) / 576460752303423488⟩, ⟨(6103025074829 : ℚ) / 576460752303423488, (437677605487 : ℚ) / 36028797018963968⟩], ![⟨(169155300546707 : ℚ) / 1152921504606846976, (175624501240481 : ℚ) / 1152921504606846976⟩, ⟨(15305129502633 : ℚ) / 576460752303423488, (79878115605673 : ℚ) / 1152921504606846976⟩, ⟨(508198576022609 : ℚ) / 1152921504606846976, (532261588694865 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.Leg6Trace.Q3.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
