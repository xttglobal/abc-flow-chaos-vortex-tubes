/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState95
import ABCFlow.Leg3Data.Q1TangentState94
import ABCFlow.Leg3Trace.Q1Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-192703270158267 : ℚ) / 1152921504606846976, (-162819065814907 : ℚ) / 1152921504606846976⟩, ⟨(-508904727525709 : ℚ) / 576460752303423488, (-936101826734905 : ℚ) / 1152921504606846976⟩, ⟨(-524248111999123 : ℚ) / 576460752303423488, (-483252041862117 : ℚ) / 576460752303423488⟩], ![⟨(-193246341778787 : ℚ) / 288230376151711744, (-663718108368447 : ℚ) / 1152921504606846976⟩, ⟨(-4142965380326113 : ℚ) / 1152921504606846976, (-3797087175906697 : ℚ) / 1152921504606846976⟩, ⟨(-1006611434621 : ℚ) / 281474976710656, (-1883629872050639 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg3Trace.Q1.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
