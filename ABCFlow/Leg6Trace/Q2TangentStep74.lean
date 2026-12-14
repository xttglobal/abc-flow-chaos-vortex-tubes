/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState75
import ABCFlow.Leg6Data.Q2TangentState74
import ABCFlow.Leg6Trace.Q2Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(-29717848022467 : ℚ) / 576460752303423488, (-50041051503731 : ℚ) / 1152921504606846976⟩, ⟨(-87176891451905 : ℚ) / 1152921504606846976, (-4922923450239 : ℚ) / 72057594037927936⟩, ⟨(12693370787005 : ℚ) / 1152921504606846976, (24393247143135 : ℚ) / 1152921504606846976⟩], ![⟨(-497334732544731 : ℚ) / 1152921504606846976, (-204450765584429 : ℚ) / 576460752303423488⟩, ⟨(-499368946959885 : ℚ) / 576460752303423488, (-232011344600385 : ℚ) / 288230376151711744⟩, ⟨(258097956995 : ℚ) / 1152921504606846976, (15997634894497 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg6Trace.Q2.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
