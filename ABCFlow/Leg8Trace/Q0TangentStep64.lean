/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState65
import ABCFlow.Leg8Data.Q0TangentState64
import ABCFlow.Leg8Trace.Q0Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(658540930029829 : ℚ) / 1152921504606846976, (353522651740573 : ℚ) / 576460752303423488⟩, ⟨(-334999361629651 : ℚ) / 576460752303423488, (-157116853455035 : ℚ) / 288230376151711744⟩, ⟨(472613386154311 : ℚ) / 1152921504606846976, (523543841534369 : ℚ) / 1152921504606846976⟩], ![⟨(1658491671420233 : ℚ) / 576460752303423488, (3597959141105763 : ℚ) / 1152921504606846976⟩, ⟨(-3815090327221345 : ℚ) / 1152921504606846976, (-1779468685475407 : ℚ) / 576460752303423488⟩, ⟨(2730393629809069 : ℚ) / 1152921504606846976, (2972453563482147 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg8Trace.Q0.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
