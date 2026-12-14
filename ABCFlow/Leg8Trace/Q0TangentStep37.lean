/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState38
import ABCFlow.Leg8Data.Q0TangentState37
import ABCFlow.Leg8Trace.Q0Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(25621608093997 : ℚ) / 1152921504606846976, (1858392554603 : ℚ) / 72057594037927936⟩, ⟨(-15354076548661 : ℚ) / 1152921504606846976, (-12587095438783 : ℚ) / 1152921504606846976⟩, ⟨(8935104498609 : ℚ) / 576460752303423488, (10273137915309 : ℚ) / 576460752303423488⟩], ![⟨(6449342733477 : ℚ) / 72057594037927936, (124991282874143 : ℚ) / 1152921504606846976⟩, ⟨(-404420035947459 : ℚ) / 576460752303423488, (-402634978348235 : ℚ) / 576460752303423488⟩, ⟨(-640834779488751 : ℚ) / 1152921504606846976, (-613676996121179 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg8Trace.Q0.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
