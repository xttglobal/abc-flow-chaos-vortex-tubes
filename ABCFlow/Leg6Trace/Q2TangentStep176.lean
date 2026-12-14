/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState177
import ABCFlow.Leg6Data.Q2TangentState176
import ABCFlow.Leg6Trace.Q2Step176

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step176 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step176
  inputBox := box176
  outputBox := box177
  tubeBox := ![![⟨(-86379260948977 : ℚ) / 576460752303423488, (-17298986975767 : ℚ) / 144115188075855872⟩, ⟨(10218033907563 : ℚ) / 72057594037927936, (226812629229127 : ℚ) / 1152921504606846976⟩, ⟨(195831515447489 : ℚ) / 576460752303423488, (420350600249771 : ℚ) / 1152921504606846976⟩], ![⟨(137209993708617 : ℚ) / 288230376151711744, (331641133380225 : ℚ) / 576460752303423488⟩, ⟨(-563833588388767 : ℚ) / 1152921504606846976, (-177764233506473 : ℚ) / 576460752303423488⟩, ⟨(-1100350083305475 : ℚ) / 1152921504606846976, (-254204239689881 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step176_accepted : step176.check = true := by
  apply step176.check_of_parts ABCFlow.Leg6Trace.Q2.step176_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
