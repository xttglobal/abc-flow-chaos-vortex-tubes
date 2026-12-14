/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState119
import ABCFlow.Leg8Data.Q3TangentState118
import ABCFlow.Leg8Trace.Q3Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(173956674287347 : ℚ) / 1152921504606846976, (6503967089145 : ℚ) / 36028797018963968⟩, ⟨(-26288416346789 : ℚ) / 1152921504606846976, (20186017427615 : ℚ) / 1152921504606846976⟩, ⟨(-40868463361275 : ℚ) / 144115188075855872, (-304534713143159 : ℚ) / 1152921504606846976⟩], ![⟨(738896188820305 : ℚ) / 1152921504606846976, (886498450283515 : ℚ) / 1152921504606846976⟩, ⟨(5105849824601 : ℚ) / 576460752303423488, (203072633922473 : ℚ) / 1152921504606846976⟩, ⟨(-1276709181081947 : ℚ) / 1152921504606846976, (-1154785353891961 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg8Trace.Q3.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
