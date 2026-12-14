/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState78
import ABCFlow.Leg7Data.Q1TangentState77
import ABCFlow.Leg7Trace.Q1Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(196631260607061 : ℚ) / 1152921504606846976, (218475879088457 : ℚ) / 1152921504606846976⟩, ⟨(-61932253622639 : ℚ) / 288230376151711744, (-118510361383139 : ℚ) / 576460752303423488⟩, ⟨(-36971699664921 : ℚ) / 288230376151711744, (-107217367908633 : ℚ) / 1152921504606846976⟩], ![⟨(46592879951677 : ℚ) / 72057594037927936, (876620919782603 : ℚ) / 1152921504606846976⟩, ⟨(-1247244581718091 : ℚ) / 1152921504606846976, (-1146159642418169 : ℚ) / 1152921504606846976⟩, ⟨(-204390897006967 : ℚ) / 1152921504606846976, (-16717558795933 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg7Trace.Q1.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
