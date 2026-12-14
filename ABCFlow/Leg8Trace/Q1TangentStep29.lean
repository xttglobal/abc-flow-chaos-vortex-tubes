/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState30
import ABCFlow.Leg8Data.Q1TangentState29
import ABCFlow.Leg8Trace.Q1Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(4164257851017 : ℚ) / 576460752303423488, (9524192412057 : ℚ) / 1152921504606846976⟩, ⟨(-1385900475805 : ℚ) / 576460752303423488, (-2173597111037 : ℚ) / 1152921504606846976⟩, ⟨(3421658552935 : ℚ) / 576460752303423488, (7619720238579 : ℚ) / 1152921504606846976⟩], ![⟨(4127866624125 : ℚ) / 1152921504606846976, (12714079351493 : ℚ) / 1152921504606846976⟩, ⟨(-376297339099495 : ℚ) / 576460752303423488, (-733378216638099 : ℚ) / 1152921504606846976⟩, ⟨(-172201751556321 : ℚ) / 288230376151711744, (-674725389381347 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg8Trace.Q1.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
