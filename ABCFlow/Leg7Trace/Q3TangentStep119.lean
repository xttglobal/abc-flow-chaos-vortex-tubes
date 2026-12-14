/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState120
import ABCFlow.Leg7Data.Q3TangentState119
import ABCFlow.Leg7Trace.Q3Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(90746638303733 : ℚ) / 576460752303423488, (109069727426095 : ℚ) / 576460752303423488⟩, ⟨(-15427931857435 : ℚ) / 576460752303423488, (18644401925997 : ℚ) / 1152921504606846976⟩, ⟨(-342916113716593 : ℚ) / 1152921504606846976, (-159376198829473 : ℚ) / 576460752303423488⟩], ![⟨(804431309561981 : ℚ) / 1152921504606846976, (485835541990599 : ℚ) / 576460752303423488⟩, ⟨(-2439784144415 : ℚ) / 288230376151711744, (205934195461023 : ℚ) / 1152921504606846976⟩, ⟨(-1394057557850163 : ℚ) / 1152921504606846976, (-1255444624447425 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg7Trace.Q3.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
