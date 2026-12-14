/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState45
import ABCFlow.Leg2Data.Q1TangentState44
import ABCFlow.Leg2Trace.Q1Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(16385690421813 : ℚ) / 288230376151711744, (76732137398417 : ℚ) / 1152921504606846976⟩, ⟨(-25552801591121 : ℚ) / 576460752303423488, (-42408769507081 : ℚ) / 1152921504606846976⟩, ⟨(11310317243287 : ℚ) / 288230376151711744, (53320445967465 : ℚ) / 1152921504606846976⟩], ![⟨(44624409803089 : ℚ) / 144115188075855872, (211780006535063 : ℚ) / 576460752303423488⟩, ⟨(-887299906002553 : ℚ) / 1152921504606846976, (-857157877610273 : ℚ) / 1152921504606846976⟩, ⟨(-309206142265147 : ℚ) / 1152921504606846976, (-231224553743975 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg2Trace.Q1.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
