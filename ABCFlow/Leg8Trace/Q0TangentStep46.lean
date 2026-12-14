/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState47
import ABCFlow.Leg8Data.Q0TangentState46
import ABCFlow.Leg8Trace.Q0Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(51024792298745 : ℚ) / 576460752303423488, (119617573479707 : ℚ) / 1152921504606846976⟩, ⟨(-83810184460191 : ℚ) / 1152921504606846976, (-34833142048865 : ℚ) / 576460752303423488⟩, ⟨(35683495099883 : ℚ) / 576460752303423488, (42194399876487 : ℚ) / 576460752303423488⟩], ![⟨(495751893285161 : ℚ) / 1152921504606846976, (587375340177943 : ℚ) / 1152921504606846976⟩, ⟨(-245315439889773 : ℚ) / 288230376151711744, (-464330546386855 : ℚ) / 576460752303423488⟩, ⟨(-38397860350209 : ℚ) / 288230376151711744, (-26412116060377 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg8Trace.Q0.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
