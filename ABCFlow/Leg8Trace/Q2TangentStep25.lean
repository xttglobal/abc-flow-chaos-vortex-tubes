/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState26
import ABCFlow.Leg8Data.Q2TangentState25
import ABCFlow.Leg8Trace.Q2Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(310247289857 : ℚ) / 72057594037927936, (2818401143529 : ℚ) / 576460752303423488⟩, ⟨(-1007566058431 : ℚ) / 1152921504606846976, (-775163356877 : ℚ) / 1152921504606846976⟩, ⟨(2277647317353 : ℚ) / 576460752303423488, (628891160733 : ℚ) / 144115188075855872⟩], ![⟨(-27152033941537 : ℚ) / 1152921504606846976, (-19061831636795 : ℚ) / 1152921504606846976⟩, ⟨(-673819669334379 : ℚ) / 1152921504606846976, (-81015830278143 : ℚ) / 144115188075855872⟩, ⟨(-628699844329261 : ℚ) / 1152921504606846976, (-605436745144633 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.Leg8Trace.Q2.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
