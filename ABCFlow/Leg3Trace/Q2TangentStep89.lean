/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState90
import ABCFlow.Leg3Data.Q2TangentState89
import ABCFlow.Leg3Trace.Q2Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-46695419151179 : ℚ) / 1152921504606846976, (-2358902595693 : ℚ) / 144115188075855872⟩, ⟨(-621356893792583 : ℚ) / 1152921504606846976, (-272968399965839 : ℚ) / 576460752303423488⟩, ⟨(-658497560056139 : ℚ) / 1152921504606846976, (-587004141082291 : ℚ) / 1152921504606846976⟩], ![⟨(-250428329834187 : ℚ) / 1152921504606846976, (-144594228314449 : ℚ) / 1152921504606846976⟩, ⟨(-645974417903913 : ℚ) / 288230376151711744, (-2272783099388517 : ℚ) / 1152921504606846976⟩, ⟨(-2544275813129891 : ℚ) / 1152921504606846976, (-1118197964461655 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg3Trace.Q2.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
