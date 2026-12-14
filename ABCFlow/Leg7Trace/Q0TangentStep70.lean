/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState71
import ABCFlow.Leg7Data.Q0TangentState70
import ABCFlow.Leg7Trace.Q0Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(406434273059143 : ℚ) / 1152921504606846976, (466868710131503 : ℚ) / 1152921504606846976⟩, ⟨(-452787485058641 : ℚ) / 1152921504606846976, (-197676482559971 : ℚ) / 576460752303423488⟩, ⟨(176928081101543 : ℚ) / 1152921504606846976, (30696795652279 : ℚ) / 144115188075855872⟩], ![⟨(1963943527635343 : ℚ) / 1152921504606846976, (72453402097277 : ℚ) / 36028797018963968⟩, ⟨(-1305913345487985 : ℚ) / 576460752303423488, (-281975085194793 : ℚ) / 144115188075855872⟩, ⟨(1359438996920337 : ℚ) / 1152921504606846976, (1713890170265597 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg7Trace.Q0.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
