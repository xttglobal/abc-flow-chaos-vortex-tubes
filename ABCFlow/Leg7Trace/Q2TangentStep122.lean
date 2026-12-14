/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState123
import ABCFlow.Leg7Data.Q2TangentState122
import ABCFlow.Leg7Trace.Q2Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(144146935843343 : ℚ) / 576460752303423488, (345353000237821 : ℚ) / 1152921504606846976⟩, ⟨(14147789821419 : ℚ) / 144115188075855872, (89222640244637 : ℚ) / 576460752303423488⟩, ⟨(-111547007676387 : ℚ) / 288230376151711744, (-392907950638439 : ℚ) / 1152921504606846976⟩], ![⟨(310681563627201 : ℚ) / 288230376151711744, (1506433803031685 : ℚ) / 1152921504606846976⟩, ⟨(592893052879667 : ℚ) / 1152921504606846976, (884174014296353 : ℚ) / 1152921504606846976⟩, ⟨(-117747894549873 : ℚ) / 72057594037927936, (-1613323536747517 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg7Trace.Q2.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
