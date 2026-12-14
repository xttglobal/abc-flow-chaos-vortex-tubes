/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState9
import ABCFlow.Leg8Data.Q3TangentState8
import ABCFlow.Leg8Trace.Q3Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-213949028443 : ℚ) / 1152921504606846976, (-7240754193 : ℚ) / 576460752303423488⟩, ⟨(-1836811928437 : ℚ) / 1152921504606846976, (-833293358093 : ℚ) / 576460752303423488⟩, ⟨(1342363848245 : ℚ) / 1152921504606846976, (1408400299749 : ℚ) / 1152921504606846976⟩], ![⟨(-311102015977159 : ℚ) / 1152921504606846976, (-285965025094489 : ℚ) / 1152921504606846976⟩, ⟨(-52893449700163 : ℚ) / 288230376151711744, (-21854844232567 : ℚ) / 144115188075855872⟩, ⟨(-87593217456107 : ℚ) / 576460752303423488, (-146986925515993 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.Leg8Trace.Q3.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
