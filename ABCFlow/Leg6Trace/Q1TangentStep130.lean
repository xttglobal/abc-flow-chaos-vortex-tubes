/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState131
import ABCFlow.Leg6Data.Q1TangentState130
import ABCFlow.Leg6Trace.Q1Step130

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step130 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step130
  inputBox := box130
  outputBox := box131
  tubeBox := ![![⟨(-608284694888807 : ℚ) / 1152921504606846976, (-530959040862097 : ℚ) / 1152921504606846976⟩, ⟨(496606550044939 : ℚ) / 1152921504606846976, (568107215375435 : ℚ) / 1152921504606846976⟩, ⟨(-275968252136837 : ℚ) / 1152921504606846976, (-2895864645897 : ℚ) / 18014398509481984⟩], ![⟨(2004682092504365 : ℚ) / 1152921504606846976, (2398419793039361 : ℚ) / 1152921504606846976⟩, ⟨(-1409255183241119 : ℚ) / 576460752303423488, (-303037297218707 : ℚ) / 144115188075855872⟩, ⟨(741175773691995 : ℚ) / 576460752303423488, (1862859791332331 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step130_accepted : step130.check = true := by
  apply step130.check_of_parts ABCFlow.Leg6Trace.Q1.step130_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
