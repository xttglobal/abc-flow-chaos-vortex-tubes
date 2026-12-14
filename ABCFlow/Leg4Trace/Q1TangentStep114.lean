/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState115
import ABCFlow.Leg4Data.Q1TangentState114
import ABCFlow.Leg4Trace.Q1Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(29204652836961 : ℚ) / 576460752303423488, (19296429361509 : ℚ) / 288230376151711744⟩, ⟨(-233386444908087 : ℚ) / 1152921504606846976, (-94698965263265 : ℚ) / 576460752303423488⟩, ⟨(-332069128021307 : ℚ) / 1152921504606846976, (-303238426617041 : ℚ) / 1152921504606846976⟩], ![⟨(296150912808119 : ℚ) / 1152921504606846976, (184280573617891 : ℚ) / 576460752303423488⟩, ⟨(-24814818531345 : ℚ) / 36028797018963968, (-156017596906359 : ℚ) / 288230376151711744⟩, ⟨(-1165497496736881 : ℚ) / 1152921504606846976, (-1065930399218723 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg4Trace.Q1.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
