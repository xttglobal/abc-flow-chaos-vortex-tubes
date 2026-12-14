/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState118
import ABCFlow.Leg7Data.Q0TangentState117
import ABCFlow.Leg7Trace.Q0Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(33096882629375 : ℚ) / 288230376151711744, (160446640631143 : ℚ) / 1152921504606846976⟩, ⟨(-111363658187375 : ℚ) / 1152921504606846976, (-33054507381367 : ℚ) / 576460752303423488⟩, ⟨(-156839281056463 : ℚ) / 576460752303423488, (-76404988632593 : ℚ) / 288230376151711744⟩], ![⟨(602124811748885 : ℚ) / 1152921504606846976, (362707626681965 : ℚ) / 576460752303423488⟩, ⟨(-335098884198745 : ℚ) / 1152921504606846976, (-8879687348147 : ℚ) / 72057594037927936⟩, ⟨(-303691040215029 : ℚ) / 288230376151711744, (-1148210588431279 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg7Trace.Q0.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
