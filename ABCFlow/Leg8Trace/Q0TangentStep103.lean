/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState104
import ABCFlow.Leg8Data.Q0TangentState103
import ABCFlow.Leg8Trace.Q0Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-5075540129891 : ℚ) / 36028797018963968, (-64745406801465 : ℚ) / 576460752303423488⟩, ⟨(-855433066897057 : ℚ) / 1152921504606846976, (-186986221981847 : ℚ) / 288230376151711744⟩, ⟨(-924200655462895 : ℚ) / 1152921504606846976, (-814007953634609 : ℚ) / 1152921504606846976⟩], ![⟨(-438797691808343 : ℚ) / 1152921504606846976, (-79662310001213 : ℚ) / 288230376151711744⟩, ⟨(-2903055882389737 : ℚ) / 1152921504606846976, (-2527234172816643 : ℚ) / 1152921504606846976⟩, ⟨(-189695965451615 : ℚ) / 72057594037927936, (-2656381517140317 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.Leg8Trace.Q0.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
