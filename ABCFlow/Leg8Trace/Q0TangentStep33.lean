/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState34
import ABCFlow.Leg8Data.Q0TangentState33
import ABCFlow.Leg8Trace.Q0Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(1799270366673 : ℚ) / 144115188075855872, (16588588630719 : ℚ) / 1152921504606846976⟩, ⟨(-3402098461015 : ℚ) / 576460752303423488, (-5484530225139 : ℚ) / 1152921504606846976⟩, ⟨(5357665742361 : ℚ) / 576460752303423488, (189096410221 : ℚ) / 18014398509481984⟩], ![⟨(42399230688355 : ℚ) / 1152921504606846976, (54963841262373 : ℚ) / 1152921504606846976⟩, ⟨(-795295182749347 : ℚ) / 1152921504606846976, (-6133618996383 : ℚ) / 9007199254740992⟩, ⟨(-347392926453127 : ℚ) / 576460752303423488, (-688278096079405 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg8Trace.Q0.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
