/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState91
import ABCFlow.Leg6Data.Q2TangentState90
import ABCFlow.Leg6Trace.Q2Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-17058996868725 : ℚ) / 1152921504606846976, (-7946141306527 : ℚ) / 576460752303423488⟩, ⟨(-15140053007109 : ℚ) / 288230376151711744, (-30087869272889 : ℚ) / 576460752303423488⟩, ⟨(-35334619845999 : ℚ) / 576460752303423488, (-16932210623447 : ℚ) / 288230376151711744⟩], ![⟨(7859652344493 : ℚ) / 576460752303423488, (27443271294559 : ℚ) / 1152921504606846976⟩, ⟨(-1020005455527575 : ℚ) / 1152921504606846976, (-998364987778613 : ℚ) / 1152921504606846976⟩, ⟨(-926264776441737 : ℚ) / 1152921504606846976, (-28113019527831 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg6Trace.Q2.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
