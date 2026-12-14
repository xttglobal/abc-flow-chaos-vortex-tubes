/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState187
import ABCFlow.Leg6Data.Q1TangentState186
import ABCFlow.Leg6Trace.Q1Step186

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step186 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step186
  inputBox := box186
  outputBox := box187
  tubeBox := ![![⟨(-392362362278707 : ℚ) / 576460752303423488, (-20067751005085 : ℚ) / 36028797018963968⟩, ⟨(-144345071531199 : ℚ) / 288230376151711744, (-109802828784669 : ℚ) / 288230376151711744⟩, ⟨(92673169369983 : ℚ) / 144115188075855872, (885514423822395 : ℚ) / 1152921504606846976⟩], ![⟨(1015181977588761 : ℚ) / 576460752303423488, (642065945897109 : ℚ) / 288230376151711744⟩, ⟨(185265116785431 : ℚ) / 144115188075855872, (1996390856570473 : ℚ) / 1152921504606846976⟩, ⟨(-1423828563619771 : ℚ) / 576460752303423488, (-2272385260717615 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step186_accepted : step186.check = true := by
  apply step186.check_of_parts ABCFlow.Leg6Trace.Q1.step186_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
