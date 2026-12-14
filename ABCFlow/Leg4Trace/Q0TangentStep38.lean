/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState39
import ABCFlow.Leg4Data.Q0TangentState38
import ABCFlow.Leg4Trace.Q0Step38

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step38 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(2865600672111 : ℚ) / 144115188075855872, (13326125332031 : ℚ) / 576460752303423488⟩, ⟨(-56372213089 : ℚ) / 4503599627370496, (-5933315187791 : ℚ) / 576460752303423488⟩, ⟨(15873536474961 : ℚ) / 1152921504606846976, (18345331279417 : ℚ) / 1152921504606846976⟩], ![⟨(24467992990691 : ℚ) / 288230376151711744, (14833643791293 : ℚ) / 144115188075855872⟩, ⟨(-196109787900067 : ℚ) / 288230376151711744, (-782133343352029 : ℚ) / 1152921504606846976⟩, ⟨(-305038936685 : ℚ) / 562949953421312, (-594913644991089 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts ABCFlow.Leg4Trace.Q0.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
