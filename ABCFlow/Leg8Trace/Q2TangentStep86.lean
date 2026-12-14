/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState87
import ABCFlow.Leg8Data.Q2TangentState86
import ABCFlow.Leg8Trace.Q2Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(15257052057847 : ℚ) / 576460752303423488, (1709321924395 : ℚ) / 36028797018963968⟩, ⟨(-258902665631799 : ℚ) / 576460752303423488, (-227258217156425 : ℚ) / 576460752303423488⟩, ⟨(-573238709976393 : ℚ) / 1152921504606846976, (-510329785975971 : ℚ) / 1152921504606846976⟩], ![⟨(24027612362419 : ℚ) / 1152921504606846976, (13416070328493 : ℚ) / 144115188075855872⟩, ⟨(-1842437855136543 : ℚ) / 1152921504606846976, (-1628783438314175 : ℚ) / 1152921504606846976⟩, ⟨(-898113273223645 : ℚ) / 576460752303423488, (-391660589498247 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg8Trace.Q2.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
