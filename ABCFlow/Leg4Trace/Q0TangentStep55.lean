/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState56
import ABCFlow.Leg4Data.Q0TangentState55
import ABCFlow.Leg4Trace.Q0Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(162454613699877 : ℚ) / 576460752303423488, (187939735266859 : ℚ) / 576460752303423488⟩, ⟨(-316849732694617 : ℚ) / 1152921504606846976, (-269070581237709 : ℚ) / 1152921504606846976⟩, ⟨(249606635509967 : ℚ) / 1152921504606846976, (18190330286019 : ℚ) / 72057594037927936⟩], ![⟨(433870189933025 : ℚ) / 288230376151711744, (504957613602129 : ℚ) / 288230376151711744⟩, ⟨(-2121135448836739 : ℚ) / 1152921504606846976, (-931571397176855 : ℚ) / 576460752303423488⟩, ⟨(580082598241147 : ℚ) / 576460752303423488, (358029818101321 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg4Trace.Q0.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
