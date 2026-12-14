/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState65
import ABCFlow.Leg6Data.Q0TangentState64
import ABCFlow.Leg6Trace.Q0Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(-127643273142309 : ℚ) / 1152921504606846976, (-59094144743301 : ℚ) / 576460752303423488⟩, ⟨(-157911700078857 : ℚ) / 1152921504606846976, (-74552703417489 : ℚ) / 576460752303423488⟩, ⟨(28541838097007 : ℚ) / 288230376151711744, (29859751990557 : ℚ) / 288230376151711744⟩], ![⟨(-1118574790168125 : ℚ) / 1152921504606846976, (-512331682231083 : ℚ) / 576460752303423488⟩, ⟨(-1582152897276319 : ℚ) / 1152921504606846976, (-1484680383092561 : ℚ) / 1152921504606846976⟩, ⟨(576042259172965 : ℚ) / 576460752303423488, (1188145836912375 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg6Trace.Q0.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
