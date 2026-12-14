/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState43
import ABCFlow.Leg2Data.Q3TangentState42
import ABCFlow.Leg2Trace.Q3Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(47963065785923 : ℚ) / 1152921504606846976, (56043792572511 : ℚ) / 1152921504606846976⟩, ⟨(-17581703955679 : ℚ) / 576460752303423488, (-7279579354347 : ℚ) / 288230376151711744⟩, ⟨(16412579437173 : ℚ) / 576460752303423488, (9621500417029 : ℚ) / 288230376151711744⟩], ![⟨(255389801937755 : ℚ) / 1152921504606846976, (151833523340913 : ℚ) / 576460752303423488⟩, ⟨(-104972416429527 : ℚ) / 144115188075855872, (-824380460933403 : ℚ) / 1152921504606846976⟩, ⟨(-437788796585591 : ℚ) / 1152921504606846976, (-47184491496961 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg2Trace.Q3.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
