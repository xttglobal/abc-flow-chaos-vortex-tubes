/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState31
import ABCFlow.Leg7Data.Q3TangentState30
import ABCFlow.Leg7Trace.Q3Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(4394813239101 : ℚ) / 576460752303423488, (2512704561065 : ℚ) / 288230376151711744⟩, ⟨(-1551371407403 : ℚ) / 576460752303423488, (-2458667026021 : ℚ) / 1152921504606846976⟩, ⟨(1761185196915 : ℚ) / 288230376151711744, (7853664224995 : ℚ) / 1152921504606846976⟩], ![⟨(5573616498163 : ℚ) / 576460752303423488, (19977929958877 : ℚ) / 1152921504606846976⟩, ⟨(-817365938740749 : ℚ) / 1152921504606846976, (-199010792013961 : ℚ) / 288230376151711744⟩, ⟨(-375554726181089 : ℚ) / 576460752303423488, (-735720977974787 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.Leg7Trace.Q3.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
