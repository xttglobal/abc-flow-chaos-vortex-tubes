/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState33
import ABCFlow.Leg2Data.Q2TangentState32
import ABCFlow.Leg2Trace.Q2Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(5495103155021 : ℚ) / 576460752303423488, (790238601031 : ℚ) / 72057594037927936⟩, ⟨(-4835981013999 : ℚ) / 1152921504606846976, (-1937373118765 : ℚ) / 576460752303423488⟩, ⟨(8365109107285 : ℚ) / 1152921504606846976, (9411365628575 : ℚ) / 1152921504606846976⟩], ![⟨(1990764982213 : ℚ) / 72057594037927936, (43115310877405 : ℚ) / 1152921504606846976⟩, ⟨(-391484391214905 : ℚ) / 576460752303423488, (-770838874364453 : ℚ) / 1152921504606846976⟩, ⟨(-691128803912905 : ℚ) / 1152921504606846976, (-43016914354661 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg2Trace.Q2.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
