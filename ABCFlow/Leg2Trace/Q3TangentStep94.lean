/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState95
import ABCFlow.Leg2Data.Q3TangentState94
import ABCFlow.Leg2Trace.Q3Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-103882128449975 : ℚ) / 576460752303423488, (-176540369540543 : ℚ) / 1152921504606846976⟩, ⟨(-33842672166581 : ℚ) / 36028797018963968, (-998172453107957 : ℚ) / 1152921504606846976⟩, ⟨(-1116188213122839 : ℚ) / 1152921504606846976, (-1030740525925503 : ℚ) / 1152921504606846976⟩], ![⟨(-796313182353899 : ℚ) / 1152921504606846976, (-687192869027787 : ℚ) / 1152921504606846976⟩, ⟨(-527933148241179 : ℚ) / 144115188075855872, (-3879368222212807 : ℚ) / 1152921504606846976⟩, ⟨(-4207163911101289 : ℚ) / 1152921504606846976, (-3851748898445499 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg2Trace.Q3.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
