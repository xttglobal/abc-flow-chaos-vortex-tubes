/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState61
import ABCFlow.Leg8Data.Q2TangentState60
import ABCFlow.Leg8Trace.Q2Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(690899823387001 : ℚ) / 1152921504606846976, (370776779320477 : ℚ) / 576460752303423488⟩, ⟨(-340133965720105 : ℚ) / 576460752303423488, (-312719911691795 : ℚ) / 576460752303423488⟩, ⟨(266201531113477 : ℚ) / 576460752303423488, (142963333906455 : ℚ) / 288230376151711744⟩], ![⟨(3569012064457745 : ℚ) / 1152921504606846976, (1919881329455455 : ℚ) / 576460752303423488⟩, ⟨(-3952902854065899 : ℚ) / 1152921504606846976, (-229003648078615 : ℚ) / 72057594037927936⟩, ⟨(2855748440378929 : ℚ) / 1152921504606846976, (3119980695077067 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg8Trace.Q2.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
