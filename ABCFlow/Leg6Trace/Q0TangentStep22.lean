/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState23
import ABCFlow.Leg6Data.Q0TangentState22
import ABCFlow.Leg6Trace.Q0Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(-15517433811133 : ℚ) / 1152921504606846976, (-7057487113739 : ℚ) / 576460752303423488⟩, ⟨(-7655987888319 : ℚ) / 288230376151711744, (-28640946861449 : ℚ) / 1152921504606846976⟩, ⟨(-4318034085235 : ℚ) / 576460752303423488, (-6779066111029 : ℚ) / 1152921504606846976⟩], ![⟨(-62513871423457 : ℚ) / 288230376151711744, (-228459694823847 : ℚ) / 1152921504606846976⟩, ⟨(544175113329749 : ℚ) / 1152921504606846976, (77831894244803 : ℚ) / 144115188075855872⟩, ⟨(715091251140163 : ℚ) / 1152921504606846976, (25224998950943 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg6Trace.Q0.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
