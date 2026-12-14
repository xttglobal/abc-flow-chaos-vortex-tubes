/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState121
import ABCFlow.Leg2Data.Q1TangentState120
import ABCFlow.Leg2Trace.Q1Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(209331454202021 : ℚ) / 1152921504606846976, (249075251149865 : ℚ) / 1152921504606846976⟩, ⟨(29088951356143 : ℚ) / 576460752303423488, (6632654244271 : ℚ) / 72057594037927936⟩, ⟨(-84215275519813 : ℚ) / 288230376151711744, (-18890211030539 : ℚ) / 72057594037927936⟩], ![⟨(989289242695715 : ℚ) / 1152921504606846976, (592884933583441 : ℚ) / 576460752303423488⟩, ⟨(380250514977345 : ℚ) / 1152921504606846976, (304668952851905 : ℚ) / 576460752303423488⟩, ⟨(-1536928677503747 : ℚ) / 1152921504606846976, (-335902390855457 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg2Trace.Q1.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
