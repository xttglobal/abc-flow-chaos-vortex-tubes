/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState37
import ABCFlow.Leg6Data.Q0TangentState36
import ABCFlow.Leg6Trace.Q0Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(946089799317 : ℚ) / 72057594037927936, (16124745587347 : ℚ) / 1152921504606846976⟩, ⟨(-258721680805 : ℚ) / 9007199254740992, (-30772147289165 : ℚ) / 1152921504606846976⟩, ⟨(-6919772986737 : ℚ) / 1152921504606846976, (-4015608555447 : ℚ) / 1152921504606846976⟩], ![⟨(-15136333311691 : ℚ) / 1152921504606846976, (33257422294603 : ℚ) / 1152921504606846976⟩, ⟨(626872193004161 : ℚ) / 1152921504606846976, (365277902983631 : ℚ) / 576460752303423488⟩, ⟨(912506260179735 : ℚ) / 1152921504606846976, (1001324270179719 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.Leg6Trace.Q0.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
