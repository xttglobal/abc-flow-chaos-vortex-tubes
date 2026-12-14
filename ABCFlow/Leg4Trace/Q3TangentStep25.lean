/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState26
import ABCFlow.Leg4Data.Q3TangentState25
import ABCFlow.Leg4Trace.Q3Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(3814171777613 : ℚ) / 1152921504606846976, (1083087809669 : ℚ) / 288230376151711744⟩, ⟨(-784309383779 : ℚ) / 1152921504606846976, (-302049211657 : ℚ) / 576460752303423488⟩, ⟨(3493979237899 : ℚ) / 1152921504606846976, (1930091980425 : ℚ) / 576460752303423488⟩], ![⟨(-31039957392311 : ℚ) / 1152921504606846976, (-23436747027451 : ℚ) / 1152921504606846976⟩, ⟨(-669797434060845 : ℚ) / 1152921504606846976, (-644665403915467 : ℚ) / 1152921504606846976⟩, ⟨(-314577366489477 : ℚ) / 576460752303423488, (-75735689976939 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.Leg4Trace.Q3.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
