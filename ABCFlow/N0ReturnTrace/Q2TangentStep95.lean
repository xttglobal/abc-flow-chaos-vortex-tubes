/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState96
import ABCFlow.N0ReturnData.Q2TangentState95
import ABCFlow.N0ReturnTrace.Q2Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-122132837728289 : ℚ) / 576460752303423488, (-215881568281693 : ℚ) / 1152921504606846976⟩, ⟨(-1209359937986081 : ℚ) / 1152921504606846976, (-1135195157511135 : ℚ) / 1152921504606846976⟩, ⟨(-625325564986825 : ℚ) / 576460752303423488, (-73321835004121 : ℚ) / 72057594037927936⟩], ![⟨(-26651772271451 : ℚ) / 36028797018963968, (-190633963845565 : ℚ) / 288230376151711744⟩, ⟨(-2188227300902533 : ℚ) / 576460752303423488, (-4091774278595527 : ℚ) / 1152921504606846976⟩, ⟨(-4386784515162673 : ℚ) / 1152921504606846976, (-4081983125626855 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.N0ReturnTrace.Q2.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
