/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState67
import ABCFlow.Leg6Data.Q0TangentState66
import ABCFlow.Leg6Trace.Q0Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(-127609961889025 : ℚ) / 1152921504606846976, (-124916280961551 : ℚ) / 1152921504606846976⟩, ⟨(-156616667308151 : ℚ) / 1152921504606846976, (-76341289535203 : ℚ) / 576460752303423488⟩, ⟨(108656500617829 : ℚ) / 1152921504606846976, (57631081600771 : ℚ) / 576460752303423488⟩], ![⟨(-1121250894965425 : ℚ) / 1152921504606846976, (-1096880005822911 : ℚ) / 1152921504606846976⟩, ⟨(-1580227332258965 : ℚ) / 1152921504606846976, (-1550918098566317 : ℚ) / 1152921504606846976⟩, ⟨(1047322050671519 : ℚ) / 1152921504606846976, (1130244219569501 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg6Trace.Q0.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
