/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState47
import ABCFlow.Leg8Data.Q3TangentState46
import ABCFlow.Leg8Trace.Q3Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(101896775838239 : ℚ) / 1152921504606846976, (119437271853165 : ℚ) / 1152921504606846976⟩, ⟨(-41817425922681 : ℚ) / 576460752303423488, (-69519888300165 : ℚ) / 1152921504606846976⟩, ⟨(71239058408537 : ℚ) / 1152921504606846976, (42118077041345 : ℚ) / 576460752303423488⟩], ![⟨(498967827275119 : ℚ) / 1152921504606846976, (591131210610149 : ℚ) / 1152921504606846976⟩, ⟨(-492679960903181 : ℚ) / 576460752303423488, (-932418900358659 : ℚ) / 1152921504606846976⟩, ⟨(-153414142076587 : ℚ) / 1152921504606846976, (-13059272247593 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg8Trace.Q3.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
