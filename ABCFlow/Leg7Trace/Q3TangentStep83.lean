/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState84
import ABCFlow.Leg7Data.Q3TangentState83
import ABCFlow.Leg7Trace.Q3Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(56767523098951 : ℚ) / 576460752303423488, (1010054072303 : ℚ) / 9007199254740992⟩, ⟨(-339366967602367 : ℚ) / 1152921504606846976, (-153322432809899 : ℚ) / 576460752303423488⟩, ⟨(-95491485854331 : ℚ) / 288230376151711744, (-337363581067619 : ℚ) / 1152921504606846976⟩], ![⟨(164310832871207 : ℚ) / 576460752303423488, (400375746986275 : ℚ) / 1152921504606846976⟩, ⟨(-1359802062603101 : ℚ) / 1152921504606846976, (-626849158729861 : ℚ) / 576460752303423488⟩, ⟨(-1164356143245739 : ℚ) / 1152921504606846976, (-492332532310965 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg7Trace.Q3.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
