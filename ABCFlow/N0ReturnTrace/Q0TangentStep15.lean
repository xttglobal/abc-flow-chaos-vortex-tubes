/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState16
import ABCFlow.N0ReturnData.Q0TangentState15
import ABCFlow.N0ReturnTrace.Q0Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(1218497010889 : ℚ) / 1152921504606846976, (720518906537 : ℚ) / 576460752303423488⟩, ⟨(-653856037899 : ℚ) / 1152921504606846976, (-16559844765 : ℚ) / 36028797018963968⟩, ⟨(1747274570827 : ℚ) / 1152921504606846976, (941617569279 : ℚ) / 576460752303423488⟩], ![⟨(-73198286577481 : ℚ) / 576460752303423488, (-126710666406931 : ℚ) / 1152921504606846976⟩, ⟨(-202116912216155 : ℚ) / 576460752303423488, (-377426137942697 : ℚ) / 1152921504606846976⟩, ⟨(-370810502948201 : ℚ) / 1152921504606846976, (-343155796390017 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.N0ReturnTrace.Q0.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
