/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState106
import ABCFlow.Leg8Data.Q1TangentState105
import ABCFlow.Leg8Trace.Q1Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-103299080326575 : ℚ) / 1152921504606846976, (-35870110213891 : ℚ) / 576460752303423488⟩, ⟨(-168379082631275 : ℚ) / 288230376151711744, (-145001629081739 : ℚ) / 288230376151711744⟩, ⟨(-736545832529749 : ℚ) / 1152921504606846976, (-639122116745715 : ℚ) / 1152921504606846976⟩], ![⟨(-235516890035135 : ℚ) / 1152921504606846976, (-123019955097105 : ℚ) / 1152921504606846976⟩, ⟨(-2301248536162071 : ℚ) / 1152921504606846976, (-493068418605471 : ℚ) / 288230376151711744⟩, ⟨(-1215968723873925 : ℚ) / 576460752303423488, (-1049104243279767 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg8Trace.Q1.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
