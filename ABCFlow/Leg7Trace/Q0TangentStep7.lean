/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState8
import ABCFlow.Leg7Data.Q0TangentState7
import ABCFlow.Leg7Trace.Q0Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-96616512357 : ℚ) / 288230376151711744, (-213471342221 : ℚ) / 1152921504606846976⟩, ⟨(-1899696381337 : ℚ) / 1152921504606846976, (-1764260028289 : ℚ) / 1152921504606846976⟩, ⟨(150117971375 : ℚ) / 144115188075855872, (1287075568739 : ℚ) / 1152921504606846976⟩], ![⟨(-165281980747855 : ℚ) / 576460752303423488, (-154046595650029 : ℚ) / 576460752303423488⟩, ⟨(-10890999722699 : ℚ) / 72057594037927936, (-133998187603645 : ℚ) / 1152921504606846976⟩, ⟨(-19334879333533 : ℚ) / 144115188075855872, (-63752321119437 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.Leg7Trace.Q0.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
