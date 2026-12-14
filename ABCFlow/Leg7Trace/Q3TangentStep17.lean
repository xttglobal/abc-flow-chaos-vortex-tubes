/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState18
import ABCFlow.Leg7Data.Q3TangentState17
import ABCFlow.Leg7Trace.Q3Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(419622680125 : ℚ) / 288230376151711744, (1929261552933 : ℚ) / 1152921504606846976⟩, ⟨(-63755302455 : ℚ) / 144115188075855872, (-211630121897 : ℚ) / 576460752303423488⟩, ⟨(2017231399817 : ℚ) / 1152921504606846976, (2196346811205 : ℚ) / 1152921504606846976⟩], ![⟨(-111607696554689 : ℚ) / 1152921504606846976, (-47875358738691 : ℚ) / 576460752303423488⟩, ⟨(-233012975039489 : ℚ) / 576460752303423488, (-436613572202783 : ℚ) / 1152921504606846976⟩, ⟨(-219921059577327 : ℚ) / 576460752303423488, (-411110889602221 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg7Trace.Q3.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
