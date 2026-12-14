/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState113
import ABCFlow.Leg2Data.Q1TangentState112
import ABCFlow.Leg2Trace.Q1Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(47528114131233 : ℚ) / 1152921504606846976, (64330535271659 : ℚ) / 1152921504606846976⟩, ⟨(-109884112711233 : ℚ) / 576460752303423488, (-180374016455139 : ℚ) / 1152921504606846976⟩, ⟨(-300922573553269 : ℚ) / 1152921504606846976, (-68354611589205 : ℚ) / 288230376151711744⟩], ![⟨(294425566465013 : ℚ) / 1152921504606846976, (182111983551459 : ℚ) / 576460752303423488⟩, ⟨(-418568076405207 : ℚ) / 576460752303423488, (-167116179748995 : ℚ) / 288230376151711744⟩, ⟨(-1178302819944667 : ℚ) / 1152921504606846976, (-1076199519424871 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg2Trace.Q1.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
