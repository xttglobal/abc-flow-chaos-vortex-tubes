/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState31
import ABCFlow.Leg6Data.Q0TangentState30
import ABCFlow.Leg6Trace.Q0Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(231123301061 : ℚ) / 72057594037927936, (6691149542055 : ℚ) / 1152921504606846976⟩, ⟨(-42661968892713 : ℚ) / 1152921504606846976, (-21064139885587 : ℚ) / 576460752303423488⟩, ⟨(-9787080221067 : ℚ) / 576460752303423488, (-4709259061607 : ℚ) / 288230376151711744⟩], ![⟨(-138175518373921 : ℚ) / 576460752303423488, (-244723839451881 : ℚ) / 1152921504606846976⟩, ⟨(279840497170063 : ℚ) / 288230376151711744, (1144707031722019 : ℚ) / 1152921504606846976⟩, ⟨(1344176310224785 : ℚ) / 1152921504606846976, (684763190261301 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.Leg6Trace.Q0.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
