/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState27
import ABCFlow.Leg7Data.Q2TangentState26
import ABCFlow.Leg7Trace.Q2Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(5247105502627 : ℚ) / 1152921504606846976, (5956072398471 : ℚ) / 1152921504606846976⟩, ⟨(-1185104559287 : ℚ) / 1152921504606846976, (-115254333463 : ℚ) / 144115188075855872⟩, ⟨(4674286939601 : ℚ) / 1152921504606846976, (2583328839795 : ℚ) / 576460752303423488⟩], ![⟨(-9902820375753 : ℚ) / 576460752303423488, (-12123916115125 : ℚ) / 1152921504606846976⟩, ⟨(-364819107776133 : ℚ) / 576460752303423488, (-701478664185013 : ℚ) / 1152921504606846976⟩, ⟨(-685124321686321 : ℚ) / 1152921504606846976, (-164992120701467 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg7Trace.Q2.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
