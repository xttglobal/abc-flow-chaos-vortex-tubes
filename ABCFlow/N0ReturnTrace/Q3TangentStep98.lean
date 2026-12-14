/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState99
import ABCFlow.N0ReturnData.Q3TangentState98
import ABCFlow.N0ReturnTrace.Q3Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-1972018969607 : ℚ) / 9007199254740992, (-241956692192471 : ℚ) / 1152921504606846976⟩, ⟨(-1189235380137701 : ℚ) / 1152921504606846976, (-1130995674817457 : ℚ) / 1152921504606846976⟩, ⟨(-155589163487149 : ℚ) / 144115188075855872, (-74534949759571 : ℚ) / 72057594037927936⟩], ![⟨(-853735115248993 : ℚ) / 1152921504606846976, (-24865117649145 : ℚ) / 36028797018963968⟩, ⟨(-4318884682595341 : ℚ) / 1152921504606846976, (-4086216947279813 : ℚ) / 1152921504606846976⟩, ⟨(-4392139699845193 : ℚ) / 1152921504606846976, (-4185679567707341 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.N0ReturnTrace.Q3.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
