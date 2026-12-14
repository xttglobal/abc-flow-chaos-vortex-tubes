/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState84
import ABCFlow.Leg7Data.Q0TangentState83
import ABCFlow.Leg7Trace.Q0Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(56375162831869 : ℚ) / 576460752303423488, (128486607889757 : ℚ) / 1152921504606846976⟩, ⟨(-169691798518415 : ℚ) / 576460752303423488, (-306560634070261 : ℚ) / 1152921504606846976⟩, ⟨(-191087071853079 : ℚ) / 576460752303423488, (-168807397406915 : ℚ) / 576460752303423488⟩], ![⟨(80084896007991 : ℚ) / 288230376151711744, (195549460188301 : ℚ) / 576460752303423488⟩, ⟨(-335628574278615 : ℚ) / 288230376151711744, (-1237563387030213 : ℚ) / 1152921504606846976⟩, ⟨(-286850223098331 : ℚ) / 288230376151711744, (-485069608564551 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg7Trace.Q0.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
