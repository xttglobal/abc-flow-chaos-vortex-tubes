/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState55
import ABCFlow.Leg8Data.Q2TangentState54
import ABCFlow.Leg8Trace.Q2Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(177662269182337 : ℚ) / 576460752303423488, (25667370889965 : ℚ) / 72057594037927936⟩, ⟨(-341757503646973 : ℚ) / 1152921504606846976, (-36270672155915 : ℚ) / 144115188075855872⟩, ⟨(133702229438465 : ℚ) / 576460752303423488, (311448281825157 : ℚ) / 1152921504606846976⟩], ![⟨(1817685113012541 : ℚ) / 1152921504606846976, (264038930120447 : ℚ) / 144115188075855872⟩, ⟨(-553072181315845 : ℚ) / 288230376151711744, (-1946508715314513 : ℚ) / 1152921504606846976⟩, ⟨(146735877139851 : ℚ) / 144115188075855872, (363089683598581 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg8Trace.Q2.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
