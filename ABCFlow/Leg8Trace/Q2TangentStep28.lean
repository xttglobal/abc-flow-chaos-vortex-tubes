/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState29
import ABCFlow.Leg8Data.Q2TangentState28
import ABCFlow.Leg8Trace.Q2Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(7297295339197 : ℚ) / 1152921504606846976, (8328854681383 : ℚ) / 1152921504606846976⟩, ⟨(-1086926348443 : ℚ) / 576460752303423488, (-845751123867 : ℚ) / 576460752303423488⟩, ⟨(6162264231237 : ℚ) / 1152921504606846976, (6843555601959 : ℚ) / 1152921504606846976⟩], ![⟨(-3798507529455 : ℚ) / 1152921504606846976, (4350850638945 : ℚ) / 1152921504606846976⟩, ⟨(-92039459655025 : ℚ) / 144115188075855872, (-357545273311525 : ℚ) / 576460752303423488⟩, ⟨(-169636354345525 : ℚ) / 288230376151711744, (-661572839827215 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg8Trace.Q2.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
