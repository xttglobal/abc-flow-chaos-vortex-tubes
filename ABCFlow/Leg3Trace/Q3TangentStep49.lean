/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState50
import ABCFlow.Leg3Data.Q3TangentState49
import ABCFlow.Leg3Trace.Q3Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(33603323461773 : ℚ) / 288230376151711744, (157565715207697 : ℚ) / 1152921504606846976⟩, ⟨(-118632205546631 : ℚ) / 1152921504606846976, (-98931771280449 : ℚ) / 1152921504606846976⟩, ⟨(96788424330899 : ℚ) / 1152921504606846976, (114593774438283 : ℚ) / 1152921504606846976⟩], ![⟨(404911428374031 : ℚ) / 576460752303423488, (956952048279235 : ℚ) / 1152921504606846976⟩, ⟨(-1227346409912379 : ℚ) / 1152921504606846976, (-1119943210836737 : ℚ) / 1152921504606846976⟩, ⟨(96344990363027 : ℚ) / 576460752303423488, (85518604251561 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.Leg3Trace.Q3.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
