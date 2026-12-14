/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState100
import ABCFlow.Leg3Data.Q2TangentState99
import ABCFlow.Leg3Trace.Q2Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-216293509830439 : ℚ) / 1152921504606846976, (-200814015632237 : ℚ) / 1152921504606846976⟩, ⟨(-1015859445125453 : ℚ) / 1152921504606846976, (-946637131628269 : ℚ) / 1152921504606846976⟩, ⟨(-267242260667579 : ℚ) / 288230376151711744, (-501815409487993 : ℚ) / 576460752303423488⟩], ![⟨(-808884534749873 : ℚ) / 1152921504606846976, (-11373946653973 : ℚ) / 18014398509481984⟩, ⟨(-4145391281329941 : ℚ) / 1152921504606846976, (-960922619159457 : ℚ) / 288230376151711744⟩, ⟨(-4240175117782271 : ℚ) / 1152921504606846976, (-3958373061118475 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg3Trace.Q2.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
