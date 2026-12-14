/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState36
import ABCFlow.Leg3Data.Q1TangentState35
import ABCFlow.Leg3Trace.Q1Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(15655420022601 : ℚ) / 1152921504606846976, (18110887032897 : ℚ) / 1152921504606846976⟩, ⟨(-1057136320261 : ℚ) / 144115188075855872, (-6883394155311 : ℚ) / 1152921504606846976⟩, ⟨(5611162743435 : ℚ) / 576460752303423488, (3197677781827 : ℚ) / 288230376151711744⟩], ![⟨(67617426717717 : ℚ) / 1152921504606846976, (10471116264941 : ℚ) / 144115188075855872⟩, ⟨(-796989522005917 : ℚ) / 1152921504606846976, (-197812105584219 : ℚ) / 288230376151711744⟩, ⟨(-672001363869467 : ℚ) / 1152921504606846976, (-327723125845985 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg3Trace.Q1.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
