/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState51
import ABCFlow.Leg7Data.Q2TangentState50
import ABCFlow.Leg7Trace.Q2Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(173085614382983 : ℚ) / 1152921504606846976, (202896471697961 : ℚ) / 1152921504606846976⟩, ⟨(-152698075719511 : ℚ) / 1152921504606846976, (-31841951786393 : ℚ) / 288230376151711744⟩, ⟨(62051489030055 : ℚ) / 576460752303423488, (146978407598721 : ℚ) / 1152921504606846976⟩], ![⟨(898187276950875 : ℚ) / 1152921504606846976, (530732515145875 : ℚ) / 576460752303423488⟩, ⟨(-1357469662430123 : ℚ) / 1152921504606846976, (-1238109026004031 : ℚ) / 1152921504606846976⟩, ⟨(210787811378619 : ℚ) / 1152921504606846976, (375891332674543 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg7Trace.Q2.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
