/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState89
import ABCFlow.Leg3Data.Q3TangentState88
import ABCFlow.Leg3Trace.Q3Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(-9677103060689 : ℚ) / 576460752303423488, (2838668685057 : ℚ) / 576460752303423488⟩, ⟨(-546973567977427 : ℚ) / 1152921504606846976, (-479483530643799 : ℚ) / 1152921504606846976⟩, ⟨(-587881890568245 : ℚ) / 1152921504606846976, (-523477113552973 : ℚ) / 1152921504606846976⟩], ![⟨(-147720809072185 : ℚ) / 1152921504606846976, (-50035404159941 : ℚ) / 1152921504606846976⟩, ⟨(-2299091265301667 : ℚ) / 1152921504606846976, (-2021072804479501 : ℚ) / 1152921504606846976⟩, ⟨(-2263359368574239 : ℚ) / 1152921504606846976, (-495984352913967 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg3Trace.Q3.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
