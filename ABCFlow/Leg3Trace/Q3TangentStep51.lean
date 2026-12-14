/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState52
import ABCFlow.Leg3Data.Q3TangentState51
import ABCFlow.Leg3Trace.Q3Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(92155239620585 : ℚ) / 576460752303423488, (107762887186359 : ℚ) / 576460752303423488⟩, ⟨(-169331030483843 : ℚ) / 1152921504606846976, (-35447859320801 : ℚ) / 288230376151711744⟩, ⟨(135335307187417 : ℚ) / 1152921504606846976, (39944437738621 : ℚ) / 288230376151711744⟩], ![⟨(561450727770905 : ℚ) / 576460752303423488, (1322084286535251 : ℚ) / 1152921504606846976⟩, ⟨(-1515972699048089 : ℚ) / 1152921504606846976, (-1354660875889375 : ℚ) / 1152921504606846976⟩, ⟨(509776568499675 : ℚ) / 1152921504606846976, (704460313825983 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg3Trace.Q3.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
