/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState70
import ABCFlow.Leg2Data.Q3TangentState69
import ABCFlow.Leg2Trace.Q3Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(330311487166771 : ℚ) / 1152921504606846976, (379270498859329 : ℚ) / 1152921504606846976⟩, ⟨(-367429561383759 : ℚ) / 1152921504606846976, (-160437149527623 : ℚ) / 576460752303423488⟩, ⟨(70454986054973 : ℚ) / 576460752303423488, (98401117782885 : ℚ) / 576460752303423488⟩], ![⟨(1766313472407021 : ℚ) / 1152921504606846976, (2084033226612697 : ℚ) / 1152921504606846976⟩, ⟨(-2347514726167691 : ℚ) / 1152921504606846976, (-506968856119315 : ℚ) / 288230376151711744⟩, ⟨(303627449819769 : ℚ) / 288230376151711744, (95866120361459 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg2Trace.Q3.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
