/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState38
import ABCFlow.Leg3Data.Q3TangentState37
import ABCFlow.Leg3Trace.Q3Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(20951039299643 : ℚ) / 1152921504606846976, (6079307828339 : ℚ) / 288230376151711744⟩, ⟨(-12587695597163 : ℚ) / 1152921504606846976, (-5159690158133 : ℚ) / 576460752303423488⟩, ⟨(14618610656409 : ℚ) / 1152921504606846976, (4203101799129 : ℚ) / 288230376151711744⟩], ![⟨(102288587416381 : ℚ) / 1152921504606846976, (123932117038961 : ℚ) / 1152921504606846976⟩, ⟨(-802248608664217 : ℚ) / 1152921504606846976, (-798987449002331 : ℚ) / 1152921504606846976⟩, ⟨(-317739491750497 : ℚ) / 576460752303423488, (-608258911845755 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg3Trace.Q3.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
