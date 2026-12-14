/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState158
import ABCFlow.Leg6Data.Q0TangentState157
import ABCFlow.Leg6Trace.Q0Step157

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step157 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step157
  inputBox := box157
  outputBox := box158
  tubeBox := ![![⟨(187963127213201 : ℚ) / 576460752303423488, (203780862557685 : ℚ) / 576460752303423488⟩, ⟨(963270741835347 : ℚ) / 576460752303423488, (15619624476977 : ℚ) / 9007199254740992⟩, ⟨(1001666818605755 : ℚ) / 576460752303423488, (2085329655299613 : ℚ) / 1152921504606846976⟩], ![⟨(-467176309634587 : ℚ) / 576460752303423488, (-874966046480563 : ℚ) / 1152921504606846976⟩, ⟨(-1252017533498567 : ℚ) / 288230376151711744, (-2381165459788511 : ℚ) / 576460752303423488⟩, ⟨(-2472608855539889 : ℚ) / 576460752303423488, (-4664299252901539 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step157_accepted : step157.check = true := by
  apply step157.check_of_parts ABCFlow.Leg6Trace.Q0.step157_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
