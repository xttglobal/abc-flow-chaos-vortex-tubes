/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState169
import ABCFlow.Leg6Data.Q0TangentState168
import ABCFlow.Leg6Trace.Q0Step168

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step168 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step168
  inputBox := box168
  outputBox := box169
  tubeBox := ![![⟨(29590783772071 : ℚ) / 1152921504606846976, (2182362590143 : ℚ) / 36028797018963968⟩, ⟨(324323865535959 : ℚ) / 576460752303423488, (762460589392119 : ℚ) / 1152921504606846976⟩, ⟨(719757345500167 : ℚ) / 1152921504606846976, (838098521256191 : ℚ) / 1152921504606846976⟩], ![⟨(6252401602929 : ℚ) / 144115188075855872, (80235254871767 : ℚ) / 576460752303423488⟩, ⟨(-1971868001633103 : ℚ) / 1152921504606846976, (-413917855180677 : ℚ) / 288230376151711744⟩, ⟨(-1984540639036179 : ℚ) / 1152921504606846976, (-1672314367733313 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step168_accepted : step168.check = true := by
  apply step168.check_of_parts ABCFlow.Leg6Trace.Q0.step168_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
