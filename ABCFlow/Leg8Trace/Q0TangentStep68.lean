/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState69
import ABCFlow.Leg8Data.Q0TangentState68
import ABCFlow.Leg8Trace.Q0Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(108252663933081 : ℚ) / 288230376151711744, (123447033559721 : ℚ) / 288230376151711744⟩, ⟨(-476819386098037 : ℚ) / 1152921504606846976, (-419371233928699 : ℚ) / 1152921504606846976⟩, ⟨(225543368749917 : ℚ) / 1152921504606846976, (292336229346659 : ℚ) / 1152921504606846976⟩], ![⟨(1030602307258961 : ℚ) / 576460752303423488, (300554577580417 : ℚ) / 144115188075855872⟩, ⟨(-1335295535399803 : ℚ) / 576460752303423488, (-1164491737887085 : ℚ) / 576460752303423488⟩, ⟨(764339786588089 : ℚ) / 576460752303423488, (1860973288718305 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg8Trace.Q0.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
