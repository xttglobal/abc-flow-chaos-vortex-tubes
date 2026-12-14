/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState75
import ABCFlow.Leg2Data.Q0TangentState74
import ABCFlow.Leg2Trace.Q0Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(23742880152923 : ℚ) / 144115188075855872, (106964279528427 : ℚ) / 576460752303423488⟩, ⟨(-221376527210981 : ℚ) / 1152921504606846976, (-50755749367889 : ℚ) / 288230376151711744⟩, ⟨(-15451420378399 : ℚ) / 288230376151711744, (-24296423564793 : ℚ) / 1152921504606846976⟩], ![⟨(852844516634407 : ℚ) / 1152921504606846976, (505058337860981 : ℚ) / 576460752303423488⟩, ⟨(-631530259733 : ℚ) / 562949953421312, (-573856940734615 : ℚ) / 576460752303423488⟩, ⟨(3673289056305 : ℚ) / 36028797018963968, (157821682222781 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg2Trace.Q0.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
