/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState77
import ABCFlow.Leg6Data.Q1TangentState76
import ABCFlow.Leg6Trace.Q1Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(-22026779010853 : ℚ) / 576460752303423488, (-36879205594511 : ℚ) / 1152921504606846976⟩, ⟨(-37163545320935 : ℚ) / 576460752303423488, (-68529139789553 : ℚ) / 1152921504606846976⟩, ⟨(-2721986590921 : ℚ) / 576460752303423488, (4176173932955 : ℚ) / 1152921504606846976⟩], ![⟨(-352245286926407 : ℚ) / 1152921504606846976, (-284099083520369 : ℚ) / 1152921504606846976⟩, ⟨(-898473723956275 : ℚ) / 1152921504606846976, (-213581135646187 : ℚ) / 288230376151711744⟩, ⟨(-201519834330371 : ℚ) / 1152921504606846976, (-47449485499527 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg6Trace.Q1.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
