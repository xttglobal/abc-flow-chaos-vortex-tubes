/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState78
import ABCFlow.Leg8Data.Q3TangentState77
import ABCFlow.Leg8Trace.Q3Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(172062049781381 : ℚ) / 1152921504606846976, (189770555294591 : ℚ) / 1152921504606846976⟩, ⟨(-114917221585175 : ℚ) / 576460752303423488, (-225334630693995 : ℚ) / 1152921504606846976⟩, ⟨(-174704240728911 : ℚ) / 1152921504606846976, (-138018512651475 : ℚ) / 1152921504606846976⟩], ![⟨(18929135709099 : ℚ) / 36028797018963968, (88458281831017 : ℚ) / 144115188075855872⟩, ⟨(-1079333281141125 : ℚ) / 1152921504606846976, (-31695670659419 : ℚ) / 36028797018963968⟩, ⟨(-331023025030301 : ℚ) / 1152921504606846976, (-170844354645797 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg8Trace.Q3.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
