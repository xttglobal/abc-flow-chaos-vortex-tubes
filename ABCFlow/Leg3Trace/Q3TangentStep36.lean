/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState37
import ABCFlow.Leg3Data.Q3TangentState36
import ABCFlow.Leg3Trace.Q3Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(18088576020751 : ℚ) / 1152921504606846976, (5240195162503 : ℚ) / 288230376151711744⟩, ⟨(-2581881710587 : ℚ) / 288230376151711744, (-8438470372553 : ℚ) / 1152921504606846976⟩, ⟨(6387427316107 : ℚ) / 576460752303423488, (3656442068919 : ℚ) / 288230376151711744⟩], ![⟨(10494635259525 : ℚ) / 144115188075855872, (25659863455183 : ℚ) / 288230376151711744⟩, ⟨(-800567486404681 : ℚ) / 1152921504606846976, (-398131021641887 : ℚ) / 576460752303423488⟩, ⟨(-328381227872421 : ℚ) / 576460752303423488, (-158748009343543 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.Leg3Trace.Q3.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
