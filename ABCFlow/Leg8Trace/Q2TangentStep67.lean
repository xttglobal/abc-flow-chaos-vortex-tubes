/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState68
import ABCFlow.Leg8Data.Q2TangentState67
import ABCFlow.Leg8Trace.Q2Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(490640652428729 : ℚ) / 1152921504606846976, (552494869168429 : ℚ) / 1152921504606846976⟩, ⟨(-266014129411501 : ℚ) / 576460752303423488, (-473913145267247 : ℚ) / 1152921504606846976⟩, ⟨(72563578507709 : ℚ) / 288230376151711744, (357673915194041 : ℚ) / 1152921504606846976⟩], ![⟨(1196838775152757 : ℚ) / 576460752303423488, (1372767804016305 : ℚ) / 576460752303423488⟩, ⟨(-3009383385600561 : ℚ) / 1152921504606846976, (-2661979473217259 : ℚ) / 1152921504606846976⟩, ⟨(1854269571561025 : ℚ) / 1152921504606846976, (2192292261785633 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg8Trace.Q2.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
