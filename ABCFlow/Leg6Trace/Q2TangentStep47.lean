/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState48
import ABCFlow.Leg6Data.Q2TangentState47
import ABCFlow.Leg6Trace.Q2Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(5153012090673 : ℚ) / 1152921504606846976, (1865412085311 : ℚ) / 288230376151711744⟩, ⟨(-26124545621939 : ℚ) / 1152921504606846976, (-24684489290703 : ℚ) / 1152921504606846976⟩, ⟨(7957667340547 : ℚ) / 576460752303423488, (9008935842527 : ℚ) / 576460752303423488⟩], ![⟨(142522343424361 : ℚ) / 1152921504606846976, (79300025685785 : ℚ) / 576460752303423488⟩, ⟨(-58519866188949 : ℚ) / 1152921504606846976, (-12905807758153 : ℚ) / 1152921504606846976⟩, ⟨(121896240683053 : ℚ) / 288230376151711744, (15648950388829 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg6Trace.Q2.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
