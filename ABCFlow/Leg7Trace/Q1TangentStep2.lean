/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState3
import ABCFlow.Leg7Trace.Q1TangentStep1
import ABCFlow.Leg7Trace.Q1Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-812803433417 : ℚ) / 1152921504606846976, (-778364829653 : ℚ) / 1152921504606846976⟩, ⟨(-63368386537 : ℚ) / 36028797018963968, (-965353334683 : ℚ) / 576460752303423488⟩, ⟨(112953142727 : ℚ) / 288230376151711744, (681063240817 : ℚ) / 1152921504606846976⟩], ![⟨(-376716823504543 : ℚ) / 1152921504606846976, (-374906893044645 : ℚ) / 1152921504606846976⟩, ⟨(41301264867603 : ℚ) / 1152921504606846976, (44810019048135 : ℚ) / 576460752303423488⟩, ⟨(-10840359926139 : ℚ) / 288230376151711744, (-14001115199709 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg7Trace.Q1.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
