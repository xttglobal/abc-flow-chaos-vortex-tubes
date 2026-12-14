/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState56
import ABCFlow.Leg7Data.Q3TangentState55
import ABCFlow.Leg7Trace.Q3Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(93737152355359 : ℚ) / 288230376151711744, (433469614068305 : ℚ) / 1152921504606846976⟩, ⟨(-360773226374217 : ℚ) / 1152921504606846976, (-19141008084995 : ℚ) / 72057594037927936⟩, ⟨(70462168321051 : ℚ) / 288230376151711744, (20526038361517 : ℚ) / 72057594037927936⟩], ![⟨(499160591676485 : ℚ) / 288230376151711744, (2321395496609987 : ℚ) / 1152921504606846976⟩, ⟨(-1213276509858137 : ℚ) / 576460752303423488, (-2133660884665299 : ℚ) / 1152921504606846976⟩, ⟨(643541144521547 : ℚ) / 576460752303423488, (1593308678933835 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg7Trace.Q3.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
