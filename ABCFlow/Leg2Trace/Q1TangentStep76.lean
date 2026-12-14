/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState77
import ABCFlow.Leg2Data.Q1TangentState76
import ABCFlow.Leg2Trace.Q1Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(159944446756397 : ℚ) / 1152921504606846976, (22165272616965 : ℚ) / 144115188075855872⟩, ⟨(-12593882945429 : ℚ) / 72057594037927936, (-193391948297825 : ℚ) / 1152921504606846976⟩, ⟨(-31107071632239 : ℚ) / 288230376151711744, (-91478136739421 : ℚ) / 1152921504606846976⟩], ![⟨(165650511908657 : ℚ) / 288230376151711744, (388482534517365 : ℚ) / 576460752303423488⟩, ⟨(-1108422420812355 : ℚ) / 1152921504606846976, (-1021184092363267 : ℚ) / 1152921504606846976⟩, ⟨(-193591465930159 : ℚ) / 1152921504606846976, (-27356060559149 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg2Trace.Q1.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
