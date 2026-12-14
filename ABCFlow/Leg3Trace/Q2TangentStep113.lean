/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState114
import ABCFlow.Leg3Data.Q2TangentState113
import ABCFlow.Leg3Trace.Q2Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(57527998170205 : ℚ) / 1152921504606846976, (73737189902409 : ℚ) / 1152921504606846976⟩, ⟨(-90469029055321 : ℚ) / 576460752303423488, (-145230608271055 : ℚ) / 1152921504606846976⟩, ⟨(-135438841808407 : ℚ) / 576460752303423488, (-249672444591163 : ℚ) / 1152921504606846976⟩], ![⟨(344319575822753 : ℚ) / 1152921504606846976, (418542070541117 : ℚ) / 1152921504606846976⟩, ⟨(-718327287164749 : ℚ) / 1152921504606846976, (-554648951373879 : ℚ) / 1152921504606846976⟩, ⟨(-283156056399255 : ℚ) / 288230376151711744, (-1050740735682381 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg3Trace.Q2.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
