/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState32
import ABCFlow.Leg8Data.Q0TangentState31
import ABCFlow.Leg8Trace.Q0Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(10908508335665 : ℚ) / 1152921504606846976, (12523481450111 : ℚ) / 1152921504606846976⟩, ⟨(-2201015162305 : ℚ) / 576460752303423488, (-3504134980477 : ℚ) / 1152921504606846976⟩, ⟨(531676046827 : ℚ) / 72057594037927936, (9532889733031 : ℚ) / 1152921504606846976⟩], ![⟨(10761033492677 : ℚ) / 576460752303423488, (15800083449687 : ℚ) / 576460752303423488⟩, ⟨(-97296991829657 : ℚ) / 144115188075855872, (-763624955107151 : ℚ) / 1152921504606846976⟩, ⟨(-698310150213313 : ℚ) / 1152921504606846976, (-172775275049181 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg8Trace.Q0.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
