/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState132
import ABCFlow.Leg6Data.Q1TangentState131
import ABCFlow.Leg6Trace.Q1Step131

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step131 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step131
  inputBox := box131
  outputBox := box132
  tubeBox := ![![⟨(-271424781482305 : ℚ) / 576460752303423488, (-473369606689229 : ℚ) / 1152921504606846976⟩, ⟨(222659328318689 : ℚ) / 576460752303423488, (15903885861561 : ℚ) / 36028797018963968⟩, ⟨(-48559114098973 : ℚ) / 288230376151711744, (-109135911501329 : ℚ) / 1152921504606846976⟩], ![⟨(858652100256433 : ℚ) / 576460752303423488, (64753945397677 : ℚ) / 36028797018963968⟩, ⟨(-1246031872234235 : ℚ) / 576460752303423488, (-1067970221032169 : ℚ) / 576460752303423488⟩, ⟨(587111645893051 : ℚ) / 576460752303423488, (1528250798621449 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step131_accepted : step131.check = true := by
  apply step131.check_of_parts ABCFlow.Leg6Trace.Q1.step131_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
