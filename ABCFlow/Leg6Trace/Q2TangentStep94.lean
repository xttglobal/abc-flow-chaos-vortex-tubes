/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState95
import ABCFlow.Leg6Data.Q2TangentState94
import ABCFlow.Leg6Trace.Q2Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-25631089267965 : ℚ) / 1152921504606846976, (-22728079089259 : ℚ) / 1152921504606846976⟩, ⟨(-57037759409833 : ℚ) / 1152921504606846976, (-54827731679971 : ℚ) / 1152921504606846976⟩, ⟨(-79754217979311 : ℚ) / 1152921504606846976, (-77486082211301 : ℚ) / 1152921504606846976⟩], ![⟨(63842958761665 : ℚ) / 1152921504606846976, (39580233391989 : ℚ) / 576460752303423488⟩, ⟨(-534633085546265 : ℚ) / 576460752303423488, (-1056351903484945 : ℚ) / 1152921504606846976⟩, ⟨(-948547077617985 : ℚ) / 1152921504606846976, (-29453757873705 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg6Trace.Q2.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
