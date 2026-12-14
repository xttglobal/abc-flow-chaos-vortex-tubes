/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState111
import ABCFlow.N0ReturnData.Q0TangentState110
import ABCFlow.N0ReturnTrace.Q0Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(133537692427 : ℚ) / 9007199254740992, (36677867893505 : ℚ) / 1152921504606846976⟩, ⟨(-79447026276199 : ℚ) / 288230376151711744, (-16750525556153 : ℚ) / 72057594037927936⟩, ⟨(-191528745818775 : ℚ) / 576460752303423488, (-339001770660775 : ℚ) / 1152921504606846976⟩], ![⟨(43270928502707 : ℚ) / 288230376151711744, (244816812828911 : ℚ) / 1152921504606846976⟩, ⟨(-285857075758211 : ℚ) / 288230376151711744, (-951136839786367 : ℚ) / 1152921504606846976⟩, ⟨(-341334605046751 : ℚ) / 288230376151711744, (-1209629061512457 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.N0ReturnTrace.Q0.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
