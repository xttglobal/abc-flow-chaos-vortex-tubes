/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState4
import ABCFlow.Leg6Data.Q3TangentState3
import ABCFlow.Leg6Trace.Q3Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-791657511787 : ℚ) / 72057594037927936, (-12469781639407 : ℚ) / 1152921504606846976⟩, ⟨(-679501132195 : ℚ) / 144115188075855872, (-1017258873495 : ℚ) / 288230376151711744⟩, ⟨(206851599691 : ℚ) / 288230376151711744, (540887349545 : ℚ) / 576460752303423488⟩], ![⟨(-8631266911901 : ℚ) / 1152921504606846976, (-5213578417967 : ℚ) / 1152921504606846976⟩, ⟨(105021331365393 : ℚ) / 1152921504606846976, (106498754777243 : ℚ) / 1152921504606846976⟩, ⟨(39214804712249 : ℚ) / 1152921504606846976, (52730509856547 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg6Trace.Q3.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
