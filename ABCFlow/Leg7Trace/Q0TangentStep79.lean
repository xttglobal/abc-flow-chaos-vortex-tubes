/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState80
import ABCFlow.Leg7Data.Q0TangentState79
import ABCFlow.Leg7Trace.Q0Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(167192032718185 : ℚ) / 1152921504606846976, (183799045866789 : ℚ) / 1152921504606846976⟩, ⟨(-249749116664101 : ℚ) / 1152921504606846976, (-60385067734285 : ℚ) / 288230376151711744⟩, ⟨(-221425003718291 : ℚ) / 1152921504606846976, (-183583377230213 : ℚ) / 1152921504606846976⟩], ![⟨(288693795737889 : ℚ) / 576460752303423488, (674675253872961 : ℚ) / 1152921504606846976⟩, ⟨(-1142884893741143 : ℚ) / 1152921504606846976, (-1099116672858919 : ℚ) / 1152921504606846976⟩, ⟨(-258360860638523 : ℚ) / 576460752303423488, (-21866235660185 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg7Trace.Q0.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
