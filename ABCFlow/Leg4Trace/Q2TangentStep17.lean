/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState18
import ABCFlow.Leg4Data.Q2TangentState17
import ABCFlow.Leg4Trace.Q2Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(1364290771089 : ℚ) / 1152921504606846976, (1569926704477 : ℚ) / 1152921504606846976⟩, ⟨(-191649715243 : ℚ) / 576460752303423488, (-313321076041 : ℚ) / 1152921504606846976⟩, ⟨(1657558502583 : ℚ) / 1152921504606846976, (1805991192889 : ℚ) / 1152921504606846976⟩], ![⟨(-56876553379687 : ℚ) / 576460752303423488, (-48961239506335 : ℚ) / 576460752303423488⟩, ⟨(-458462525657013 : ℚ) / 1152921504606846976, (-431039497058045 : ℚ) / 1152921504606846976⟩, ⟨(-106776818159053 : ℚ) / 288230376151711744, (-399583193352445 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg4Trace.Q2.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
