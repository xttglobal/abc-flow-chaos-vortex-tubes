/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState178
import ABCFlow.Leg6Data.Q2TangentState177
import ABCFlow.Leg6Trace.Q2Step177

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step177 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step177
  inputBox := box177
  outputBox := box178
  tubeBox := ![![⟨(-203070461814151 : ℚ) / 1152921504606846976, (-163275356581875 : ℚ) / 1152921504606846976⟩, ⟨(55714792878981 : ℚ) / 576460752303423488, (21993750542325 : ℚ) / 144115188075855872⟩, ⟨(391125706905241 : ℚ) / 1152921504606846976, (412697462616803 : ℚ) / 1152921504606846976⟩], ![⟨(305937732512899 : ℚ) / 576460752303423488, (93755343800547 : ℚ) / 144115188075855872⟩, ⟨(-417222445426301 : ℚ) / 1152921504606846976, (-199630973544789 : ℚ) / 1152921504606846976⟩, ⟨(-1123866453613795 : ℚ) / 1152921504606846976, (-1024973883512905 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step177_accepted : step177.check = true := by
  apply step177.check_of_parts ABCFlow.Leg6Trace.Q2.step177_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
