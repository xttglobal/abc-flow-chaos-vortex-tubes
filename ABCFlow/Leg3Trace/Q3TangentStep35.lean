/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState36
import ABCFlow.Leg3Data.Q3TangentState35
import ABCFlow.Leg3Trace.Q3Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(15643583690201 : ℚ) / 1152921504606846976, (9048336725985 : ℚ) / 576460752303423488⟩, ⟨(-4222585177867 : ℚ) / 576460752303423488, (-6873639230063 : ℚ) / 1152921504606846976⟩, ⟨(11214136060499 : ℚ) / 1152921504606846976, (3195174995867 : ℚ) / 288230376151711744⟩], ![⟨(68047003483063 : ℚ) / 1152921504606846976, (84260740824229 : ℚ) / 1152921504606846976⟩, ⟨(-399166048585177 : ℚ) / 576460752303423488, (-396252529350025 : ℚ) / 576460752303423488⟩, ⟨(-672828268678299 : ℚ) / 1152921504606846976, (-328141995036867 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg3Trace.Q3.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
