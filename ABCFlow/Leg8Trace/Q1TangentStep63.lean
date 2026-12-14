/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState64
import ABCFlow.Leg8Data.Q1TangentState63
import ABCFlow.Leg8Trace.Q1Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(352096324682063 : ℚ) / 576460752303423488, (368241210587165 : ℚ) / 576460752303423488⟩, ⟨(-691575339115979 : ℚ) / 1152921504606846976, (-667345212134259 : ℚ) / 1152921504606846976⟩, ⟨(260538655479005 : ℚ) / 576460752303423488, (278124138923501 : ℚ) / 576460752303423488⟩], ![⟨(3583600385273085 : ℚ) / 1152921504606846976, (3778318501820401 : ℚ) / 1152921504606846976⟩, ⟨(-3963826034409491 : ℚ) / 1152921504606846976, (-475241354805971 : ℚ) / 144115188075855872⟩, ⟨(740108338244245 : ℚ) / 288230376151711744, (1557717780502053 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.Leg8Trace.Q1.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
