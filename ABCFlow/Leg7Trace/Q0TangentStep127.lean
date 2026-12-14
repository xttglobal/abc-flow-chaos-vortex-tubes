/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState128
import ABCFlow.Leg7Data.Q0TangentState127
import ABCFlow.Leg7Trace.Q0Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(608962919968547 : ℚ) / 1152921504606846976, (693081654100395 : ℚ) / 1152921504606846976⟩, ⟨(458688049323057 : ℚ) / 1152921504606846976, (33632959641343 : ℚ) / 72057594037927936⟩, ⟨(-776774318404583 : ℚ) / 1152921504606846976, (-346749594417847 : ℚ) / 576460752303423488⟩], ![⟨(1292087855537945 : ℚ) / 576460752303423488, (1493114001013445 : ℚ) / 576460752303423488⟩, ⟨(512466936541311 : ℚ) / 288230376151711744, (303076792730991 : ℚ) / 144115188075855872⟩, ⟨(-3358030783363411 : ℚ) / 1152921504606846976, (-736216809895049 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg7Trace.Q0.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
