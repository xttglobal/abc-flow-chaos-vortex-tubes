/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState116
import ABCFlow.N0ReturnData.Q2TangentState115
import ABCFlow.N0ReturnTrace.Q2Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(101128720863343 : ℚ) / 1152921504606846976, (30752968627281 : ℚ) / 288230376151711744⟩, ⟨(-31929629941381 : ℚ) / 288230376151711744, (-44648526795211 : ℚ) / 576460752303423488⟩, ⟨(-70073176956335 : ℚ) / 288230376151711744, (-269061352742167 : ℚ) / 1152921504606846976⟩], ![⟨(483397726056085 : ℚ) / 1152921504606846976, (578675877581781 : ℚ) / 1152921504606846976⟩, ⟨(-26020420467467 : ℚ) / 72057594037927936, (-251633877655785 : ℚ) / 1152921504606846976⟩, ⟨(-539129540490943 : ℚ) / 576460752303423488, (-1044376086986835 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.N0ReturnTrace.Q2.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
