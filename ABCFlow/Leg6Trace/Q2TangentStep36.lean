/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState37
import ABCFlow.Leg6Data.Q2TangentState36
import ABCFlow.Leg6Trace.Q2Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(236513224323 : ℚ) / 18014398509481984, (16122423723873 : ℚ) / 1152921504606846976⟩, ⟨(-8274938212543 : ℚ) / 288230376151711744, (-30756167771629 : ℚ) / 1152921504606846976⟩, ⟨(-431721344431 : ℚ) / 72057594037927936, (-2002149539615 : ℚ) / 576460752303423488⟩], ![⟨(-14840845186919 : ℚ) / 1152921504606846976, (33487132646613 : ℚ) / 1152921504606846976⟩, ⟨(312961050236973 : ℚ) / 576460752303423488, (729544698885971 : ℚ) / 1152921504606846976⟩, ⟨(911568687855779 : ℚ) / 1152921504606846976, (1000310694333557 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.Leg6Trace.Q2.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
