/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState106
import ABCFlow.N0ReturnData.Q3TangentState105
import ABCFlow.N0ReturnTrace.Q3Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-23533139872451 : ℚ) / 288230376151711744, (-64908642273511 : ℚ) / 1152921504606846976⟩, ⟨(-310699059446865 : ℚ) / 576460752303423488, (-267546623671739 : ℚ) / 576460752303423488⟩, ⟨(-680046659559253 : ℚ) / 1152921504606846976, (-590129611166575 : ℚ) / 1152921504606846976⟩], ![⟨(-114026686581303 : ℚ) / 576460752303423488, (-7299467309861 : ℚ) / 72057594037927936⟩, ⟨(-568418452723713 : ℚ) / 288230376151711744, (-1948740985558585 : ℚ) / 1152921504606846976⟩, ⟨(-2405611608659275 : ℚ) / 1152921504606846976, (-2076141996103267 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.N0ReturnTrace.Q3.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
