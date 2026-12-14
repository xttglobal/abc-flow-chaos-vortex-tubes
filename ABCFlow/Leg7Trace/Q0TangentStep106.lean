/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState107
import ABCFlow.Leg7Data.Q0TangentState106
import ABCFlow.Leg7Trace.Q0Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-27092533645413 : ℚ) / 288230376151711744, (-18722617240461 : ℚ) / 288230376151711744⟩, ⟨(-89031083353587 : ℚ) / 144115188075855872, (-38309475121189 : ℚ) / 72057594037927936⟩, ⟨(-97207656632745 : ℚ) / 144115188075855872, (-21066733248433 : ℚ) / 36028797018963968⟩], ![⟨(-127410732387213 : ℚ) / 576460752303423488, (-129543668548583 : ℚ) / 1152921504606846976⟩, ⟨(-2538479274112893 : ℚ) / 1152921504606846976, (-543109647586175 : ℚ) / 288230376151711744⟩, ⟨(-334082230146853 : ℚ) / 144115188075855872, (-287582727096843 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.Leg7Trace.Q0.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
