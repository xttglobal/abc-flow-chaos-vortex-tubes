/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState113
import ABCFlow.Leg7Data.Q1TangentState112
import ABCFlow.Leg7Trace.Q1Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(36844164374183 : ℚ) / 1152921504606846976, (29067815982201 : ℚ) / 576460752303423488⟩, ⟨(-159633920238837 : ℚ) / 576460752303423488, (-133238988340715 : ℚ) / 576460752303423488⟩, ⟨(-50035536701157 : ℚ) / 144115188075855872, (-357075292502673 : ℚ) / 1152921504606846976⟩], ![⟨(255915330832617 : ℚ) / 1152921504606846976, (334922409118733 : ℚ) / 1152921504606846976⟩, ⟨(-283798585570359 : ℚ) / 288230376151711744, (-929772618719073 : ℚ) / 1152921504606846976⟩, ⟨(-1418188443699519 : ℚ) / 1152921504606846976, (-632925527320301 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg7Trace.Q1.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
