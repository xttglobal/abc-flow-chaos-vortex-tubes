/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState74
import ABCFlow.Leg6Data.Q2TangentState73
import ABCFlow.Leg6Trace.Q2Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(-34331668957545 : ℚ) / 576460752303423488, (-58250166230587 : ℚ) / 1152921504606846976⟩, ⟨(-95464033321099 : ℚ) / 1152921504606846976, (-85758033721519 : ℚ) / 1152921504606846976⟩, ⟨(726629412985 : ℚ) / 36028797018963968, (35956811842031 : ℚ) / 1152921504606846976⟩], ![⟨(-145854510974545 : ℚ) / 288230376151711744, (-485625647387319 : ℚ) / 1152921504606846976⟩, ⟨(-1067279662787659 : ℚ) / 1152921504606846976, (-983547925841727 : ℚ) / 1152921504606846976⟩, ⟨(115877273578707 : ℚ) / 1152921504606846976, (253878378469737 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg6Trace.Q2.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
