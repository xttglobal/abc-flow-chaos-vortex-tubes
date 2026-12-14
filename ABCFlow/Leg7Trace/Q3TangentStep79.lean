/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState80
import ABCFlow.Leg7Data.Q3TangentState79
import ABCFlow.Leg7Trace.Q3Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(84036927842467 : ℚ) / 576460752303423488, (184797460245369 : ℚ) / 1152921504606846976⟩, ⟨(-125109968218377 : ℚ) / 576460752303423488, (-60535892916735 : ℚ) / 288230376151711744⟩, ⟨(-55247632624101 : ℚ) / 288230376151711744, (-183006943920295 : ℚ) / 1152921504606846976⟩], ![⟨(294638180385649 : ℚ) / 576460752303423488, (344049903108239 : ℚ) / 576460752303423488⟩, ⟨(-1158811006715053 : ℚ) / 1152921504606846976, (-557062528175547 : ℚ) / 576460752303423488⟩, ⟨(-524578310829297 : ℚ) / 1152921504606846976, (-355181400967553 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg7Trace.Q3.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
