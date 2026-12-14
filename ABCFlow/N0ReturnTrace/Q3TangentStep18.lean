/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState19
import ABCFlow.N0ReturnData.Q3TangentState18
import ABCFlow.N0ReturnTrace.Q3Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(1927065212107 : ℚ) / 1152921504606846976, (275171373691 : ℚ) / 144115188075855872⟩, ⟨(-400446108491 : ℚ) / 1152921504606846976, (-334574046521 : ℚ) / 1152921504606846976⟩, ⟨(2222379443745 : ℚ) / 1152921504606846976, (2429451885737 : ℚ) / 1152921504606846976⟩], ![⟨(-3061882255645 : ℚ) / 36028797018963968, (-83577523510995 : ℚ) / 1152921504606846976⟩, ⟨(-486311908415069 : ℚ) / 1152921504606846976, (-458658214351887 : ℚ) / 1152921504606846976⟩, ⟨(-452647410517847 : ℚ) / 1152921504606846976, (-106326845745601 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.N0ReturnTrace.Q3.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
