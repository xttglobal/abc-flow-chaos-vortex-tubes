/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState40
import ABCFlow.Leg3Data.Q1TangentState39
import ABCFlow.Leg3Trace.Q1Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(14132250172837 : ℚ) / 576460752303423488, (8226129838871 : ℚ) / 288230376151711744⟩, ⟨(-4644529452577 : ℚ) / 288230376151711744, (-15309042135605 : ℚ) / 1152921504606846976⟩, ⟨(9709032616041 : ℚ) / 576460752303423488, (1407868602033 : ℚ) / 72057594037927936⟩], ![⟨(73743721750615 : ℚ) / 576460752303423488, (11048039177301 : ℚ) / 72057594037927936⟩, ⟨(-805901714690789 : ℚ) / 1152921504606846976, (-400875558781111 : ℚ) / 576460752303423488⟩, ⟨(-143881536806635 : ℚ) / 288230376151711744, (-134165279168007 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg3Trace.Q1.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
