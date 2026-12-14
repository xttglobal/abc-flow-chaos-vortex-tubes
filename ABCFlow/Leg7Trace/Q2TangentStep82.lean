/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState83
import ABCFlow.Leg7Data.Q2TangentState82
import ABCFlow.Leg7Trace.Q2Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(128093381140731 : ℚ) / 1152921504606846976, (71377140321575 : ℚ) / 576460752303423488⟩, ⟨(-307312161004549 : ℚ) / 1152921504606846976, (-70332261607515 : ℚ) / 288230376151711744⟩, ⟨(-21136812225745 : ℚ) / 72057594037927936, (-296603258540719 : ℚ) / 1152921504606846976⟩], ![⟨(388851892653833 : ℚ) / 1152921504606846976, (462448674706859 : ℚ) / 1152921504606846976⟩, ⟨(-629260334162129 : ℚ) / 576460752303423488, (-295133872238895 : ℚ) / 288230376151711744⟩, ⟨(-495101537879587 : ℚ) / 576460752303423488, (-820728719515353 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg7Trace.Q2.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
