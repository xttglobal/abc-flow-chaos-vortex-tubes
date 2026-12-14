/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState25
import ABCFlow.Leg3Data.Q0TangentState24
import ABCFlow.Leg3Trace.Q0Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(27938053919 : ℚ) / 9007199254740992, (4056513494317 : ℚ) / 1152921504606846976⟩, ⟨(-635640822567 : ℚ) / 1152921504606846976, (-30802854091 : ℚ) / 72057594037927936⟩, ⟨(421807363031 : ℚ) / 144115188075855872, (3722599615261 : ℚ) / 1152921504606846976⟩], ![⟨(-17860313589587 : ℚ) / 576460752303423488, (-13643888149747 : ℚ) / 576460752303423488⟩, ⟨(-323134039635067 : ℚ) / 576460752303423488, (-310019413252023 : ℚ) / 576460752303423488⟩, ⟨(-604102407605259 : ℚ) / 1152921504606846976, (-579804390964863 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg3Trace.Q0.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
