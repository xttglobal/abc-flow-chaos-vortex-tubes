/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState60
import ABCFlow.Leg2Data.Q1TangentState59
import ABCFlow.Leg2Trace.Q1Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(282192511025917 : ℚ) / 576460752303423488, (308003277140655 : ℚ) / 576460752303423488⟩, ⟨(-557978682503257 : ℚ) / 1152921504606846976, (-504409118488855 : ℚ) / 1152921504606846976⟩, ⟨(108826118916427 : ℚ) / 288230376151711744, (238107965908887 : ℚ) / 576460752303423488⟩], ![⟨(414848234415071 : ℚ) / 144115188075855872, (1816773082587713 : ℚ) / 576460752303423488⟩, ⟨(-3720749700519315 : ℚ) / 1152921504606846976, (-1699062193355987 : ℚ) / 576460752303423488⟩, ⟨(654269660188379 : ℚ) / 288230376151711744, (2918318706515327 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg2Trace.Q1.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
