/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState122
import ABCFlow.Leg3Data.Q0TangentState121
import ABCFlow.Leg3Trace.Q0Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(227598128469507 : ℚ) / 1152921504606846976, (270436871276133 : ℚ) / 1152921504606846976⟩, ⟨(91309341558169 : ℚ) / 1152921504606846976, (2201074477783 : ℚ) / 18014398509481984⟩, ⟨(-350209047381569 : ℚ) / 1152921504606846976, (-155378796770227 : ℚ) / 576460752303423488⟩], ![⟨(560040424676495 : ℚ) / 576460752303423488, (671300141810341 : ℚ) / 576460752303423488⟩, ⟨(550343832995773 : ℚ) / 1152921504606846976, (800098901747029 : ℚ) / 1152921504606846976⟩, ⟨(-1688175845745591 : ℚ) / 1152921504606846976, (-731065411617421 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg3Trace.Q0.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
