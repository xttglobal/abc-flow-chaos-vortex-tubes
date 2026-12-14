/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState89
import ABCFlow.Leg2Data.Q2TangentState88
import ABCFlow.Leg2Trace.Q2Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(-12559353282501 : ℚ) / 576460752303423488, (480262090639 : ℚ) / 288230376151711744⟩, ⟨(-9198551707033 : ℚ) / 18014398509481984, (-516168148571341 : ℚ) / 1152921504606846976⟩, ⟨(-78918752936709 : ℚ) / 144115188075855872, (-562241031123241 : ℚ) / 1152921504606846976⟩], ![⟨(-10340421702741 : ℚ) / 72057594037927936, (-32994870600045 : ℚ) / 576460752303423488⟩, ⟨(-1170336541972189 : ℚ) / 576460752303423488, (-2057702453335641 : ℚ) / 1152921504606846976⟩, ⟨(-1151324147229285 : ℚ) / 576460752303423488, (-1009536235678623 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg2Trace.Q2.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
