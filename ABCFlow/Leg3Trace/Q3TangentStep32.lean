/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState33
import ABCFlow.Leg3Data.Q3TangentState32
import ABCFlow.Leg3Trace.Q3Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(10228770232201 : ℚ) / 1152921504606846976, (11767710029423 : ℚ) / 1152921504606846976⟩, ⟨(-4499924885271 : ℚ) / 1152921504606846976, (-3605680120225 : ℚ) / 1152921504606846976⟩, ⟨(3892764148089 : ℚ) / 576460752303423488, (8759415558781 : ℚ) / 1152921504606846976⟩], ![⟨(30974085458555 : ℚ) / 1152921504606846976, (42088477259477 : ℚ) / 1152921504606846976⟩, ⟨(-782927930953211 : ℚ) / 1152921504606846976, (-770851380473001 : ℚ) / 1152921504606846976⟩, ⟨(-692356781694455 : ℚ) / 1152921504606846976, (-344693362282935 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg3Trace.Q3.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
