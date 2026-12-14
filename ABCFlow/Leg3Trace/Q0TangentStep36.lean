/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState37
import ABCFlow.Leg3Data.Q0TangentState36
import ABCFlow.Leg3Trace.Q0Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(18109898041013 : ℚ) / 1152921504606846976, (10493176024897 : ℚ) / 576460752303423488⟩, ⟨(-10349303862837 : ℚ) / 1152921504606846976, (-8456351952411 : ℚ) / 1152921504606846976⟩, ⟨(6394934708305 : ℚ) / 576460752303423488, (14644134434599 : ℚ) / 1152921504606846976⟩], ![⟨(83219254366383 : ℚ) / 1152921504606846976, (50896333710551 : ℚ) / 576460752303423488⟩, ⟨(-798428236505517 : ℚ) / 1152921504606846976, (-198562768086091 : ℚ) / 288230376151711744⟩, ⟨(-655504828358367 : ℚ) / 1152921504606846976, (-633738125205177 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.Leg3Trace.Q0.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
