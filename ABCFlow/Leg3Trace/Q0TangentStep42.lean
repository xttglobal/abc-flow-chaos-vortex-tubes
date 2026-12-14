/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState43
import ABCFlow.Leg3Data.Q0TangentState42
import ABCFlow.Leg3Trace.Q0Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(44721261603961 : ℚ) / 1152921504606846976, (52258042274555 : ℚ) / 1152921504606846976⟩, ⟨(-8200774431385 : ℚ) / 288230376151711744, (-27164199606361 : ℚ) / 1152921504606846976⟩, ⟨(15311278141113 : ℚ) / 576460752303423488, (35907454535681 : ℚ) / 1152921504606846976⟩], ![⟨(248733605602537 : ℚ) / 1152921504606846976, (147932601400461 : ℚ) / 576460752303423488⟩, ⟨(-208147718372375 : ℚ) / 288230376151711744, (-409042329620303 : ℚ) / 576460752303423488⟩, ⟨(-440450242713481 : ℚ) / 1152921504606846976, (-190496413541691 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg3Trace.Q0.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
