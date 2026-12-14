/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState84
import ABCFlow.Leg2Data.Q0TangentState83
import ABCFlow.Leg2Trace.Q0Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(78057230265705 : ℚ) / 1152921504606846976, (11539057993695 : ℚ) / 144115188075855872⟩, ⟨(-156415714776727 : ℚ) / 576460752303423488, (-69862808860975 : ℚ) / 288230376151711744⟩, ⟨(-177955770649665 : ℚ) / 576460752303423488, (-316058975003649 : ℚ) / 1152921504606846976⟩], ![⟨(113249858871559 : ℚ) / 576460752303423488, (4546145887213 : ℚ) / 18014398509481984⟩, ⟨(-1316760550198155 : ℚ) / 1152921504606846976, (-149582101286213 : ℚ) / 144115188075855872⟩, ⟨(-37431936048487 : ℚ) / 36028797018963968, (-514304179191859 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg2Trace.Q0.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
