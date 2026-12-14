/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState64
import ABCFlow.Leg2Data.Q0TangentState63
import ABCFlow.Leg2Trace.Q0Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(606572471772755 : ℚ) / 1152921504606846976, (636111068529377 : ℚ) / 1152921504606846976⟩, ⟨(-298970113852327 : ℚ) / 576460752303423488, (-575296244555471 : ℚ) / 1152921504606846976⟩, ⟨(223893398020111 : ℚ) / 576460752303423488, (239875071838225 : ℚ) / 576460752303423488⟩], ![⟨(3510494863543877 : ℚ) / 1152921504606846976, (3712232715248715 : ℚ) / 1152921504606846976⟩, ⟨(-3900085172595363 : ℚ) / 1152921504606846976, (-3729873603455143 : ℚ) / 1152921504606846976⟩, ⟨(2901671265410665 : ℚ) / 1152921504606846976, (765997757995937 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.Leg2Trace.Q0.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
