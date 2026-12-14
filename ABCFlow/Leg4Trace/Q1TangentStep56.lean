/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState57
import ABCFlow.Leg4Data.Q1TangentState56
import ABCFlow.Leg4Trace.Q1Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(375187303625681 : ℚ) / 1152921504606846976, (215472008500649 : ℚ) / 576460752303423488⟩, ⟨(-184771565370121 : ℚ) / 576460752303423488, (-39530471444011 : ℚ) / 144115188075855872⟩, ⟨(290424503752055 : ℚ) / 1152921504606846976, (335917357850465 : ℚ) / 1152921504606846976⟩], ![⟨(2016668638735313 : ℚ) / 1152921504606846976, (1164635028438273 : ℚ) / 576460752303423488⟩, ⟨(-2410346510817317 : ℚ) / 1152921504606846976, (-2118493919033107 : ℚ) / 1152921504606846976⟩, ⟨(89341926528259 : ℚ) / 72057594037927936, (1726961569628395 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg4Trace.Q1.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
