/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState110
import ABCFlow.Leg3Data.Q0TangentState109
import ABCFlow.Leg3Trace.Q0Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-3940125266463 : ℚ) / 1152921504606846976, (14902981241865 : ℚ) / 1152921504606846976⟩, ⟨(-20687072811649 : ℚ) / 72057594037927936, (-70326594742815 : ℚ) / 288230376151711744⟩, ⟨(-47880312958483 : ℚ) / 144115188075855872, (-335648879187745 : ℚ) / 1152921504606846976⟩], ![⟨(47538182266309 : ℚ) / 576460752303423488, (172463213151123 : ℚ) / 1152921504606846976⟩, ⟨(-168535025890733 : ℚ) / 144115188075855872, (-283636559892907 : ℚ) / 288230376151711744⟩, ⟨(-1527581868352047 : ℚ) / 1152921504606846976, (-1336988151274207 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg3Trace.Q0.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
