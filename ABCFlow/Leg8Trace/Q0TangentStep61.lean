/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState62
import ABCFlow.Leg8Data.Q0TangentState61
import ABCFlow.Leg8Trace.Q0Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(720022217083327 : ℚ) / 1152921504606846976, (754529024234893 : ℚ) / 1152921504606846976⟩, ⟨(-350645437348039 : ℚ) / 576460752303423488, (-660593693888547 : ℚ) / 1152921504606846976⟩, ⟨(552832029876157 : ℚ) / 1152921504606846976, (578175904055779 : ℚ) / 1152921504606846976⟩], ![⟨(1847922724627313 : ℚ) / 576460752303423488, (3878138703914377 : ℚ) / 1152921504606846976⟩, ⟨(-4028831057853663 : ℚ) / 1152921504606846976, (-1909362945934819 : ℚ) / 576460752303423488⟩, ⟨(749281219464493 : ℚ) / 288230376151711744, (796157748266723 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg8Trace.Q0.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
