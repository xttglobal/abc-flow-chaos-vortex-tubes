/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState118
import ABCFlow.Leg6Data.Q3TangentState117
import ABCFlow.Leg6Trace.Q3Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(-740266003311339 : ℚ) / 1152921504606846976, (-650780559530385 : ℚ) / 1152921504606846976⟩, ⟨(516566200766913 : ℚ) / 1152921504606846976, (604407880565529 : ℚ) / 1152921504606846976⟩, ⟨(-570030373308043 : ℚ) / 1152921504606846976, (-125675896728347 : ℚ) / 288230376151711744⟩], ![⟨(2864462106134135 : ℚ) / 1152921504606846976, (820228234019361 : ℚ) / 288230376151711744⟩, ⟨(-3449284294353055 : ℚ) / 1152921504606846976, (-3049644256917547 : ℚ) / 1152921504606846976⟩, ⟨(127085933692037 : ℚ) / 72057594037927936, (2432278600648557 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg6Trace.Q3.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
