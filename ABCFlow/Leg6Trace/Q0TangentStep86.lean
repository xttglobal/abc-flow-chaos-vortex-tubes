/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState87
import ABCFlow.Leg6Data.Q0TangentState86
import ABCFlow.Leg6Trace.Q0Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(-14933805478875 : ℚ) / 1152921504606846976, (-14360669239239 : ℚ) / 1152921504606846976⟩, ⟨(-30016118410667 : ℚ) / 576460752303423488, (-59584574842533 : ℚ) / 1152921504606846976⟩, ⟨(-29302108430279 : ℚ) / 576460752303423488, (-6834691929109 : ℚ) / 144115188075855872⟩], ![⟨(-33285989749201 : ℚ) / 1152921504606846976, (-9009654424443 : ℚ) / 576460752303423488⟩, ⟨(-234000027384713 : ℚ) / 288230376151711744, (-228136611998379 : ℚ) / 288230376151711744⟩, ⟨(-406795258339631 : ℚ) / 576460752303423488, (-768674182576763 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg6Trace.Q0.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
