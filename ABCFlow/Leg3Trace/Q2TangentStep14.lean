/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState15
import ABCFlow.Leg3Data.Q2TangentState14
import ABCFlow.Leg3Trace.Q2Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(869795059761 : ℚ) / 1152921504606846976, (1055210410423 : ℚ) / 1152921504606846976⟩, ⟨(-336526913829 : ℚ) / 576460752303423488, (-551158311517 : ℚ) / 1152921504606846976⟩, ⟨(707048770149 : ℚ) / 576460752303423488, (756391255883 : ℚ) / 576460752303423488⟩], ![⟨(-41524427615031 : ℚ) / 288230376151711744, (-144495372096217 : ℚ) / 1152921504606846976⟩, ⟨(-94367657160821 : ℚ) / 288230376151711744, (-350837776629485 : ℚ) / 1152921504606846976⟩, ⟨(-85910389476421 : ℚ) / 288230376151711744, (-315730374404137 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg3Trace.Q2.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
