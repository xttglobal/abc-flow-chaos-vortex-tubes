/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState52
import ABCFlow.Leg6Data.Q3TangentState51
import ABCFlow.Leg6Trace.Q3Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(-4204187679163 : ℚ) / 576460752303423488, (-131624195629 : ℚ) / 36028797018963968⟩, ⟨(-18856000870589 : ℚ) / 576460752303423488, (-16889675980391 : ℚ) / 576460752303423488⟩, ⟨(26128914092831 : ℚ) / 1152921504606846976, (14859981388319 : ℚ) / 576460752303423488⟩], ![⟨(24963645069175 : ℚ) / 1152921504606846976, (63752564785187 : ℚ) / 1152921504606846976⟩, ⟨(-263285756232949 : ℚ) / 1152921504606846976, (-102827661545429 : ℚ) / 576460752303423488⟩, ⟨(500786489329875 : ℚ) / 1152921504606846976, (517176717205727 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg6Trace.Q3.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
