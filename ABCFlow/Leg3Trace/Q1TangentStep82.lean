/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState83
import ABCFlow.Leg3Data.Q1TangentState82
import ABCFlow.Leg3Trace.Q1Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(88477875517657 : ℚ) / 1152921504606846976, (6271437516965 : ℚ) / 72057594037927936⟩, ⟨(-260902910064013 : ℚ) / 1152921504606846976, (-117946298679335 : ℚ) / 576460752303423488⟩, ⟨(-294517261322261 : ℚ) / 1152921504606846976, (-260327264411465 : ℚ) / 1152921504606846976⟩], ![⟨(294968486151691 : ℚ) / 1152921504606846976, (89114746842293 : ℚ) / 288230376151711744⟩, ⟨(-297378653112583 : ℚ) / 288230376151711744, (-137401153367075 : ℚ) / 144115188075855872⟩, ⟨(-254037627718237 : ℚ) / 288230376151711744, (-215047053306187 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg3Trace.Q1.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
