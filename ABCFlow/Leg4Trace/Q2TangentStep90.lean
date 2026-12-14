/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState91
import ABCFlow.Leg4Data.Q2TangentState90
import ABCFlow.Leg4Trace.Q2Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-30385048393525 : ℚ) / 1152921504606846976, (-2218671677491 : ℚ) / 1152921504606846976⟩, ⟨(-652236589120765 : ℚ) / 1152921504606846976, (-571730382834893 : ℚ) / 1152921504606846976⟩, ⟨(-695888360933237 : ℚ) / 1152921504606846976, (-619465809895971 : ℚ) / 1152921504606846976⟩], ![⟨(-163122951885675 : ℚ) / 1152921504606846976, (-34901588365347 : ℚ) / 576460752303423488⟩, ⟨(-2317071162084375 : ℚ) / 1152921504606846976, (-2031314320076913 : ℚ) / 1152921504606846976⟩, ⟨(-2292774308237135 : ℚ) / 1152921504606846976, (-251066185599301 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg4Trace.Q2.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
