/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState61
import ABCFlow.N0ReturnData.Q3TangentState60
import ABCFlow.N0ReturnTrace.Q3Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(646886669707333 : ℚ) / 1152921504606846976, (173219428522501 : ℚ) / 288230376151711744⟩, ⟨(-636394869287513 : ℚ) / 1152921504606846976, (-293161658059023 : ℚ) / 576460752303423488⟩, ⟨(249204691265065 : ℚ) / 576460752303423488, (133528701320371 : ℚ) / 288230376151711744⟩], ![⟨(1781736598898625 : ℚ) / 576460752303423488, (239094806062075 : ℚ) / 72057594037927936⟩, ⟨(-3940363289284195 : ℚ) / 1152921504606846976, (-3659301207081207 : ℚ) / 1152921504606846976⟩, ⟨(1427636868464633 : ℚ) / 576460752303423488, (3111766555441307 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.N0ReturnTrace.Q3.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
