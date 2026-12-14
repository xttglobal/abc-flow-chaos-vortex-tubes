/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState69
import ABCFlow.Leg6Data.Q2TangentState68
import ABCFlow.Leg6Trace.Q2Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(-59779798110585 : ℚ) / 576460752303423488, (-110261703129437 : ℚ) / 1152921504606846976⟩, ⟨(-146355275323697 : ℚ) / 1152921504606846976, (-68135867834233 : ℚ) / 576460752303423488⟩, ⟨(87504641572057 : ℚ) / 1152921504606846976, (49935661124729 : ℚ) / 576460752303423488⟩], ![⟨(-1054072889932627 : ℚ) / 1152921504606846976, (-967079410637667 : ℚ) / 1152921504606846976⟩, ⟨(-1505461382182553 : ℚ) / 1152921504606846976, (-1416719016023727 : ℚ) / 1152921504606846976⟩, ⟨(811872557850309 : ℚ) / 1152921504606846976, (474848563172947 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg6Trace.Q2.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
