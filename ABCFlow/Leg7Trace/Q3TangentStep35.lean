/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState36
import ABCFlow.Leg7Data.Q3TangentState35
import ABCFlow.Leg7Trace.Q3Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(17486675141751 : ℚ) / 1152921504606846976, (10094730990555 : ℚ) / 576460752303423488⟩, ⟨(-4533410712273 : ℚ) / 576460752303423488, (-7382154603343 : ℚ) / 1152921504606846976⟩, ⟨(6267191647241 : ℚ) / 576460752303423488, (14239504722753 : ℚ) / 1152921504606846976⟩], ![⟨(32250929567479 : ℚ) / 576460752303423488, (39957018233289 : ℚ) / 576460752303423488⟩, ⟨(-436259771536993 : ℚ) / 576460752303423488, (-215794481910209 : ℚ) / 288230376151711744⟩, ⟨(-751820849118075 : ℚ) / 1152921504606846976, (-739540974349933 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg7Trace.Q3.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
