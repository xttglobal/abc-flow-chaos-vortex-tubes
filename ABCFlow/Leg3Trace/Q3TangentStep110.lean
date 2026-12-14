/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState111
import ABCFlow.Leg3Data.Q3TangentState110
import ABCFlow.Leg3Trace.Q3Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(192768358733 : ℚ) / 18014398509481984, (7466858298253 : ℚ) / 288230376151711744⟩, ⟨(-290008593258255 : ℚ) / 1152921504606846976, (-245038984678977 : ℚ) / 1152921504606846976⟩, ⟨(-346965671927733 : ℚ) / 1152921504606846976, (-306656953697997 : ℚ) / 1152921504606846976⟩], ![⟨(80554538193451 : ℚ) / 576460752303423488, (234150790722327 : ℚ) / 1152921504606846976⟩, ⟨(-1191894272484657 : ℚ) / 1152921504606846976, (-248562170852953 : ℚ) / 288230376151711744⟩, ⟨(-704839497051803 : ℚ) / 576460752303423488, (-1246595916499133 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg3Trace.Q3.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
