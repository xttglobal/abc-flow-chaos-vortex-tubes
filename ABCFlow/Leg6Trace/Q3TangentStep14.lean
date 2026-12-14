/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState15
import ABCFlow.Leg6Data.Q3TangentState14
import ABCFlow.Leg6Trace.Q3Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(-17591501274715 : ℚ) / 1152921504606846976, (-8562945132383 : ℚ) / 576460752303423488⟩, ⟨(-18150033108679 : ℚ) / 1152921504606846976, (-8473174382323 : ℚ) / 576460752303423488⟩, ⟨(35394661409 : ℚ) / 144115188075855872, (678754415301 : ℚ) / 1152921504606846976⟩], ![⟨(-100117260475437 : ℚ) / 1152921504606846976, (-86706563586701 : ℚ) / 1152921504606846976⟩, ⟨(99524013470001 : ℚ) / 576460752303423488, (221836980174167 : ℚ) / 1152921504606846976⟩, ⟨(257641246943543 : ℚ) / 1152921504606846976, (146548245096379 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg6Trace.Q3.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
