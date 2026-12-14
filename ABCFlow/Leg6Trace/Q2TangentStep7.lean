/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState8
import ABCFlow.Leg6Data.Q2TangentState7
import ABCFlow.Leg6Trace.Q2Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-883315066993 : ℚ) / 72057594037927936, (-6837339544643 : ℚ) / 576460752303423488⟩, ⟨(-10172598404485 : ℚ) / 1152921504606846976, (-9007074876781 : ℚ) / 1152921504606846976⟩, ⟨(1422766418827 : ℚ) / 1152921504606846976, (188660655635 : ℚ) / 144115188075855872⟩], ![⟨(-7351232940423 : ℚ) / 288230376151711744, (-2883700509685 : ℚ) / 144115188075855872⟩, ⟨(58390720910831 : ℚ) / 576460752303423488, (122684085718683 : ℚ) / 1152921504606846976⟩, ⟨(96852341743049 : ℚ) / 1152921504606846976, (113558709912399 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.Leg6Trace.Q2.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
