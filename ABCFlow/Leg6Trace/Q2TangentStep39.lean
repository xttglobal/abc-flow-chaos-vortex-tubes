/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState40
import ABCFlow.Leg6Data.Q2TangentState39
import ABCFlow.Leg6Trace.Q2Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(8000768355595 : ℚ) / 576460752303423488, (8134903107389 : ℚ) / 576460752303423488⟩, ⟨(-27255238862009 : ℚ) / 1152921504606846976, (-25495356655263 : ℚ) / 1152921504606846976⟩, ⟨(196899736751 : ℚ) / 288230376151711744, (3182231926867 : ℚ) / 1152921504606846976⟩], ![⟨(99274837029323 : ℚ) / 1152921504606846976, (66041999896823 : ℚ) / 576460752303423488⟩, ⟨(366987314781249 : ℚ) / 1152921504606846976, (226664299388853 : ℚ) / 576460752303423488⟩, ⟨(708632006776729 : ℚ) / 1152921504606846976, (388175531308375 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg6Trace.Q2.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
