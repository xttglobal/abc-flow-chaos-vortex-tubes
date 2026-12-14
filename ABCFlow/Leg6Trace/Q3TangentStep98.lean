/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState99
import ABCFlow.Leg6Data.Q3TangentState98
import ABCFlow.Leg6Trace.Q3Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-43492230116131 : ℚ) / 1152921504606846976, (-18852728972823 : ℚ) / 576460752303423488⟩, ⟨(-22419172470799 : ℚ) / 576460752303423488, (-39636886797767 : ℚ) / 1152921504606846976⟩, ⟨(-88952943614687 : ℚ) / 1152921504606846976, (-43136464055347 : ℚ) / 576460752303423488⟩], ![⟨(134914357256471 : ℚ) / 1152921504606846976, (161199218567541 : ℚ) / 1152921504606846976⟩, ⟨(-1083408590373303 : ℚ) / 1152921504606846976, (-1078399210880239 : ℚ) / 1152921504606846976⟩, ⟨(-222798169302903 : ℚ) / 288230376151711744, (-856553769396073 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg6Trace.Q3.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
