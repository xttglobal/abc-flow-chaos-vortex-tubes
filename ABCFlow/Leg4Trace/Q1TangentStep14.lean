/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState15
import ABCFlow.Leg4Data.Q1TangentState14
import ABCFlow.Leg4Trace.Q1Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(816999264509 : ℚ) / 1152921504606846976, (123952391959 : ℚ) / 144115188075855872⟩, ⟨(-159086772165 : ℚ) / 288230376151711744, (-522061382675 : ℚ) / 1152921504606846976⟩, ⟨(1326335861149 : ℚ) / 1152921504606846976, (709482882369 : ℚ) / 576460752303423488⟩], ![⟨(-166791217760415 : ℚ) / 1152921504606846976, (-145331970314559 : ℚ) / 1152921504606846976⟩, ⟨(-188565038676063 : ℚ) / 576460752303423488, (-350426726563289 : ℚ) / 1152921504606846976⟩, ⟨(-172392950401445 : ℚ) / 576460752303423488, (-39600715589963 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg4Trace.Q1.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
