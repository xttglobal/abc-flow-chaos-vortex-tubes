/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState106
import ABCFlow.N0ReturnData.Q0TangentState105
import ABCFlow.N0ReturnTrace.Q0Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-93173146694495 : ℚ) / 1152921504606846976, (-64087011101521 : ℚ) / 1152921504606846976⟩, ⟨(-617543176676119 : ℚ) / 1152921504606846976, (-531745343583193 : ℚ) / 1152921504606846976⟩, ⟨(-337994622672031 : ℚ) / 576460752303423488, (-146650113394521 : ℚ) / 288230376151711744⟩], ![⟨(-110419089342539 : ℚ) / 576460752303423488, (-111422329246235 : ℚ) / 1152921504606846976⟩, ⟨(-1116511345286289 : ℚ) / 576460752303423488, (-1913716266879165 : ℚ) / 1152921504606846976⟩, ⟨(-147644615018449 : ℚ) / 72057594037927936, (-509681347382549 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.N0ReturnTrace.Q0.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
