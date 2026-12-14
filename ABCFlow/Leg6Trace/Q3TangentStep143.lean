/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState144
import ABCFlow.Leg6Data.Q3TangentState143
import ABCFlow.Leg6Trace.Q3Step143

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step143 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step143
  inputBox := box143
  outputBox := box144
  tubeBox := ![![⟨(-179278052937541 : ℚ) / 1152921504606846976, (-155783705673113 : ℚ) / 1152921504606846976⟩, ⟨(223805769273689 : ℚ) / 576460752303423488, (501583428211353 : ℚ) / 1152921504606846976⟩, ⟨(257827079706755 : ℚ) / 576460752303423488, (583322150117087 : ℚ) / 1152921504606846976⟩], ![⟨(56774992595459 : ℚ) / 288230376151711744, (9724176133091 : ℚ) / 36028797018963968⟩, ⟨(-1477972193227957 : ℚ) / 1152921504606846976, (-337127555279711 : ℚ) / 288230376151711744⟩, ⟨(-143302478087229 : ℚ) / 144115188075855872, (-940429307296567 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step143_accepted : step143.check = true := by
  apply step143.check_of_parts ABCFlow.Leg6Trace.Q3.step143_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
