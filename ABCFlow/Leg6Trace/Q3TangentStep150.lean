/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState151
import ABCFlow.Leg6Data.Q3TangentState150
import ABCFlow.Leg6Trace.Q3Step150

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step150 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step150
  inputBox := box150
  outputBox := box151
  tubeBox := ![![⟨(49928176926961 : ℚ) / 1152921504606846976, (103751695516349 : ℚ) / 1152921504606846976⟩, ⟨(1064370195212921 : ℚ) / 1152921504606846976, (607760948640551 : ℚ) / 576460752303423488⟩, ⟨(1146746913219555 : ℚ) / 1152921504606846976, (1290515491128441 : ℚ) / 1152921504606846976⟩], ![⟨(-398943649246277 : ℚ) / 1152921504606846976, (-276174583258703 : ℚ) / 1152921504606846976⟩, ⟨(-3151272790695407 : ℚ) / 1152921504606846976, (-2741355440060901 : ℚ) / 1152921504606846976⟩, ⟨(-1486683416102111 : ℚ) / 576460752303423488, (-2562760051907277 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step150_accepted : step150.check = true := by
  apply step150.check_of_parts ABCFlow.Leg6Trace.Q3.step150_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
