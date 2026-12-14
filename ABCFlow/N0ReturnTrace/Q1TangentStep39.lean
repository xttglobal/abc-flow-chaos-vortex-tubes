/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState40
import ABCFlow.N0ReturnData.Q1TangentState39
import ABCFlow.N0ReturnTrace.Q1Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(32619671756609 : ℚ) / 1152921504606846976, (37974006825437 : ℚ) / 1152921504606846976⟩, ⟨(-21439782527743 : ℚ) / 1152921504606846976, (-8833374923513 : ℚ) / 576460752303423488⟩, ⟨(11202301932613 : ℚ) / 576460752303423488, (6497190719945 : ℚ) / 288230376151711744⟩], ![⟨(75415791306151 : ℚ) / 576460752303423488, (180697846730693 : ℚ) / 1152921504606846976⟩, ⟨(-202233604936523 : ℚ) / 288230376151711744, (-402159857293647 : ℚ) / 576460752303423488⟩, ⟨(-143406181460843 : ℚ) / 288230376151711744, (-66792298957737 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.N0ReturnTrace.Q1.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
