/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState114
import ABCFlow.Leg2Data.Q0TangentState113
import ABCFlow.Leg2Trace.Q0Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(7850466932787 : ℚ) / 144115188075855872, (40005026213507 : ℚ) / 576460752303423488⟩, ⟨(-46102773949925 : ℚ) / 288230376151711744, (-18398524247811 : ℚ) / 144115188075855872⟩, ⟨(-140705734081877 : ℚ) / 576460752303423488, (-130022725969557 : ℚ) / 576460752303423488⟩], ![⟨(176375115776629 : ℚ) / 576460752303423488, (427610037500529 : ℚ) / 1152921504606846976⟩, ⟨(-171946627912283 : ℚ) / 288230376151711744, (-526165941596523 : ℚ) / 1152921504606846976⟩, ⟨(-17393488908961 : ℚ) / 18014398509481984, (-32375633074037 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg2Trace.Q0.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
