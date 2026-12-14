/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState46
import ABCFlow.Leg7Data.Q3TangentState45
import ABCFlow.Leg7Trace.Q3Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(39259175461967 : ℚ) / 576460752303423488, (91917803737987 : ℚ) / 1152921504606846976⟩, ⟨(-7657159387651 : ℚ) / 144115188075855872, (-50872852920637 : ℚ) / 1152921504606846976⟩, ⟨(26922916901051 : ℚ) / 576460752303423488, (31749705705717 : ℚ) / 576460752303423488⟩], ![⟨(98144261369791 : ℚ) / 288230376151711744, (465502804379165 : ℚ) / 1152921504606846976⟩, ⟨(-488629672682529 : ℚ) / 576460752303423488, (-944175480134693 : ℚ) / 1152921504606846976⟩, ⟨(-348089016426219 : ℚ) / 1152921504606846976, (-262955128055791 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.Leg7Trace.Q3.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
