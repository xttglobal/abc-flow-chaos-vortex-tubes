/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState78
import ABCFlow.Leg2Data.Q2TangentState77
import ABCFlow.Leg2Trace.Q2Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(147871091462843 : ℚ) / 1152921504606846976, (20365008573311 : ℚ) / 144115188075855872⟩, ⟨(-198867784660061 : ℚ) / 1152921504606846976, (-195511119190939 : ℚ) / 1152921504606846976⟩, ⟨(-154337233228739 : ℚ) / 1152921504606846976, (-61364944896781 : ℚ) / 576460752303423488⟩], ![⟨(294422071490211 : ℚ) / 576460752303423488, (687363854340093 : ℚ) / 1152921504606846976⟩, ⟨(-1057780816048307 : ℚ) / 1152921504606846976, (-498214566834497 : ℚ) / 576460752303423488⟩, ⟨(-21116841232927 : ℚ) / 72057594037927936, (-181396333505951 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg2Trace.Q2.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
