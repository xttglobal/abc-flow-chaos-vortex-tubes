/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState84
import ABCFlow.Leg4Data.Q1TangentState83
import ABCFlow.Leg4Trace.Q1Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(102552056287771 : ℚ) / 1152921504606846976, (114295985351497 : ℚ) / 1152921504606846976⟩, ⟨(-276315925072665 : ℚ) / 1152921504606846976, (-250979036736127 : ℚ) / 1152921504606846976⟩, ⟨(-310020612562993 : ℚ) / 1152921504606846976, (-68333612232253 : ℚ) / 288230376151711744⟩], ![⟨(305376603272713 : ℚ) / 1152921504606846976, (90486279848883 : ℚ) / 288230376151711744⟩, ⟨(-135349462546307 : ℚ) / 144115188075855872, (-502860325176303 : ℚ) / 576460752303423488⟩, ⟨(-904960161519627 : ℚ) / 1152921504606846976, (-759641017763121 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg4Trace.Q1.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
