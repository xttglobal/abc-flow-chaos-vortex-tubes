/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState8
import ABCFlow.Leg6Data.Q1TangentState7
import ABCFlow.Leg6Trace.Q1Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-14133335361631 : ℚ) / 1152921504606846976, (-1709362027847 : ℚ) / 144115188075855872⟩, ⟨(-5086317555171 : ℚ) / 576460752303423488, (-9007104030715 : ℚ) / 1152921504606846976⟩, ⟨(1422867787237 : ℚ) / 1152921504606846976, (377355458979 : ℚ) / 288230376151711744⟩], ![⟨(-7350090527375 : ℚ) / 288230376151711744, (-720798910747 : ℚ) / 36028797018963968⟩, ⟨(116781801686517 : ℚ) / 1152921504606846976, (122684272137075 : ℚ) / 1152921504606846976⟩, ⟨(24212760607469 : ℚ) / 288230376151711744, (113556897983511 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.Leg6Trace.Q1.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
