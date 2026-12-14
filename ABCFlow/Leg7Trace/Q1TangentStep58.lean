/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState59
import ABCFlow.Leg7Data.Q1TangentState58
import ABCFlow.Leg7Trace.Q1Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(17554834087945 : ℚ) / 36028797018963968, (629632514509937 : ℚ) / 1152921504606846976⟩, ⟨(-552681856897541 : ℚ) / 1152921504606846976, (-121196773555541 : ℚ) / 288230376151711744⟩, ⟨(26915463831641 : ℚ) / 72057594037927936, (484967017222817 : ℚ) / 1152921504606846976⟩], ![⟨(2997208873978007 : ℚ) / 1152921504606846976, (843567330104839 : ℚ) / 288230376151711744⟩, ⟨(-1720086945069221 : ℚ) / 576460752303423488, (-3068773763352143 : ℚ) / 1152921504606846976⟩, ⟨(1119949764639273 : ℚ) / 576460752303423488, (162177861324923 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg7Trace.Q1.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
