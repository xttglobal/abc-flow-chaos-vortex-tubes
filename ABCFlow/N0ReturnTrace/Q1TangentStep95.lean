/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState96
import ABCFlow.N0ReturnData.Q1TangentState95
import ABCFlow.N0ReturnTrace.Q1Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-122098432070389 : ℚ) / 576460752303423488, (-215893631439895 : ℚ) / 1152921504606846976⟩, ⟨(-302126984398111 : ℚ) / 288230376151711744, (-1134614665804429 : ℚ) / 1152921504606846976⟩, ⟨(-312456483835059 : ℚ) / 288230376151711744, (-586287860026367 : ℚ) / 576460752303423488⟩], ![⟨(-424481003067161 : ℚ) / 576460752303423488, (-759336786981927 : ℚ) / 1152921504606846976⟩, ⟨(-136125340217935 : ℚ) / 36028797018963968, (-4073403275379337 : ℚ) / 1152921504606846976⟩, ⟨(-1091510123499337 : ℚ) / 288230376151711744, (-4063300252374229 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.N0ReturnTrace.Q1.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
