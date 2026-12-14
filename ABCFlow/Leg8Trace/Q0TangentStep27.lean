/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState28
import ABCFlow.Leg8Data.Q0TangentState27
import ABCFlow.Leg8Trace.Q0Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(6410402491685 : ℚ) / 1152921504606846976, (7303387381585 : ℚ) / 1152921504606846976⟩, ⟨(-847631534611 : ℚ) / 576460752303423488, (-1309823361539 : ℚ) / 1152921504606846976⟩, ⟨(5564765938855 : ℚ) / 1152921504606846976, (6166622331019 : ℚ) / 1152921504606846976⟩], ![⟨(-5867708647423 : ℚ) / 576460752303423488, (-3872873554745 : ℚ) / 1152921504606846976⟩, ⟨(-358371726759191 : ℚ) / 576460752303423488, (-346922403974569 : ℚ) / 576460752303423488⟩, ⟨(-332076175636097 : ℚ) / 576460752303423488, (-644752415784495 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg8Trace.Q0.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
