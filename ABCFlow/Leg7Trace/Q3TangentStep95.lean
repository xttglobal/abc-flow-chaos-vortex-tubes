/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState96
import ABCFlow.Leg7Data.Q3TangentState95
import ABCFlow.Leg7Trace.Q3Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-62655602596533 : ℚ) / 288230376151711744, (-212127721792141 : ℚ) / 1152921504606846976⟩, ⟨(-1317253985173661 : ℚ) / 1152921504606846976, (-605905150914387 : ℚ) / 576460752303423488⟩, ⟨(-1356715164286709 : ℚ) / 1152921504606846976, (-1250707820506543 : ℚ) / 1152921504606846976⟩], ![⟨(-443649049787191 : ℚ) / 576460752303423488, (-762658230174061 : ℚ) / 1152921504606846976⟩, ⟨(-1181815827786253 : ℚ) / 288230376151711744, (-4329618955243093 : ℚ) / 1152921504606846976⟩, ⟨(-4701654278723443 : ℚ) / 1152921504606846976, (-4292220452798099 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg7Trace.Q3.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
