/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState71
import ABCFlow.Leg2Data.Q2TangentState70
import ABCFlow.Leg2Trace.Q2Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(9131603348197 : ℚ) / 36028797018963968, (168060574150303 : ℚ) / 576460752303423488⟩, ⟨(-20433552168413 : ℚ) / 72057594037927936, (-285365126780421 : ℚ) / 1152921504606846976⟩, ⟨(92823721077233 : ℚ) / 1152921504606846976, (9076192357301 : ℚ) / 72057594037927936⟩], ![⟨(189732313750863 : ℚ) / 144115188075855872, (1802642296598931 : ℚ) / 1152921504606846976⟩, ⟨(-1032483938362345 : ℚ) / 576460752303423488, (-888643616153615 : ℚ) / 576460752303423488⟩, ⟨(472160245616407 : ℚ) / 576460752303423488, (77569656199955 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg2Trace.Q2.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
