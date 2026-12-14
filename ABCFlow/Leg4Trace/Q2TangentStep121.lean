/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState122
import ABCFlow.Leg4Data.Q2TangentState121
import ABCFlow.Leg4Trace.Q2Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(105713925607173 : ℚ) / 576460752303423488, (31531750292399 : ℚ) / 144115188075855872⟩, ⟨(18776153365595 : ℚ) / 576460752303423488, (88680543161265 : ℚ) / 1152921504606846976⟩, ⟨(-179129710694067 : ℚ) / 576460752303423488, (-324687263656699 : ℚ) / 1152921504606846976⟩], ![⟨(218417530222955 : ℚ) / 288230376151711744, (1054378763190233 : ℚ) / 1152921504606846976⟩, ⟨(7705712324913 : ℚ) / 36028797018963968, (462092468413867 : ℚ) / 1152921504606846976⟩, ⟨(-356586165523985 : ℚ) / 288230376151711744, (-1255020541881525 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg4Trace.Q2.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
