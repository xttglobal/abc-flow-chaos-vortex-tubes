/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState47
import ABCFlow.Leg3Data.Q1TangentState46
import ABCFlow.Leg3Trace.Q1Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(83616418008337 : ℚ) / 1152921504606846976, (98020377219459 : ℚ) / 1152921504606846976⟩, ⟨(-34402180248943 : ℚ) / 576460752303423488, (-57193364210261 : ℚ) / 1152921504606846976⟩, ⟨(14644359767315 : ℚ) / 288230376151711744, (34638442495579 : ℚ) / 576460752303423488⟩], ![⟨(489952817258047 : ℚ) / 1152921504606846976, (290264839570697 : ℚ) / 576460752303423488⟩, ⟨(-969658466357829 : ℚ) / 1152921504606846976, (-917705828210567 : ℚ) / 1152921504606846976⟩, ⟨(-18772946016861 : ℚ) / 144115188075855872, (-50338921929455 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg3Trace.Q1.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
