/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState16
import ABCFlow.Leg2Data.Q0TangentState15
import ABCFlow.Leg2Trace.Q0Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(1133687003399 : ℚ) / 1152921504606846976, (1340745440119 : ℚ) / 1152921504606846976⟩, ⟨(-304101509797 : ℚ) / 576460752303423488, (-61611101465 : ℚ) / 144115188075855872⟩, ⟨(203215402407 : ℚ) / 144115188075855872, (219029395117 : ℚ) / 144115188075855872⟩], ![⟨(-73206831376581 : ℚ) / 576460752303423488, (-63364267398003 : ℚ) / 576460752303423488⟩, ⟨(-202105676968959 : ℚ) / 576460752303423488, (-47176398923875 : ℚ) / 144115188075855872⟩, ⟨(-185382727585215 : ℚ) / 576460752303423488, (-343113470358279 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg2Trace.Q0.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
