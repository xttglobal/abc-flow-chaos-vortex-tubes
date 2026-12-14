/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState43
import ABCFlow.Leg3Data.Q1TangentState42
import ABCFlow.Leg3Trace.Q1Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(22350236246701 : ℚ) / 576460752303423488, (52233292125209 : ℚ) / 1152921504606846976⟩, ⟨(-32780315868511 : ℚ) / 1152921504606846976, (-6786327172415 : ℚ) / 288230376151711744⟩, ⟨(3825759790411 : ℚ) / 144115188075855872, (17943748083749 : ℚ) / 576460752303423488⟩], ![⟨(249314883478059 : ℚ) / 1152921504606846976, (148270119985157 : ℚ) / 576460752303423488⟩, ⟨(-833591647646797 : ℚ) / 1152921504606846976, (-819026510846979 : ℚ) / 1152921504606846976⟩, ⟨(-220365280119149 : ℚ) / 576460752303423488, (-381208918609401 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg3Trace.Q1.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
