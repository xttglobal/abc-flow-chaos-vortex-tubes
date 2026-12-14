/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState75
import ABCFlow.Leg3Data.Q1TangentState74
import ABCFlow.Leg3Trace.Q1Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(181560990935023 : ℚ) / 1152921504606846976, (799631836177 : ℚ) / 4503599627370496⟩, ⟨(-52804827670625 : ℚ) / 288230376151711744, (-96608233732203 : ℚ) / 576460752303423488⟩, ⟨(-54151018980459 : ℚ) / 1152921504606846976, (-9162809762111 : ℚ) / 576460752303423488⟩], ![⟨(867053995194325 : ℚ) / 1152921504606846976, (1027413122992725 : ℚ) / 1152921504606846976⟩, ⟨(-1307362286055297 : ℚ) / 1152921504606846976, (-578883147519085 : ℚ) / 576460752303423488⟩, ⟨(139417892831739 : ℚ) / 1152921504606846976, (42500776929367 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg3Trace.Q1.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
