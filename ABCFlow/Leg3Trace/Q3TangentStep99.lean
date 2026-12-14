/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState100
import ABCFlow.Leg3Data.Q3TangentState99
import ABCFlow.Leg3Trace.Q3Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-216575234814547 : ℚ) / 1152921504606846976, (-201138833283197 : ℚ) / 1152921504606846976⟩, ⟨(-254320966134995 : ℚ) / 288230376151711744, (-474073174367109 : ℚ) / 576460752303423488⟩, ⟨(-535196584820709 : ℚ) / 576460752303423488, (-502580498094977 : ℚ) / 576460752303423488⟩], ![⟨(-203419416572215 : ℚ) / 288230376151711744, (-91574145603971 : ℚ) / 144115188075855872⟩, ⟨(-2084013345766787 : ℚ) / 576460752303423488, (-1932727110033849 : ℚ) / 576460752303423488⟩, ⟨(-2131756333995417 : ℚ) / 576460752303423488, (-1990494217610463 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg3Trace.Q3.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
