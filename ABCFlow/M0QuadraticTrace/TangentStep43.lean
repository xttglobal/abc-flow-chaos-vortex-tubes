/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState44
import ABCFlow.M0QuadraticData.TangentState43
import ABCFlow.M0QuadraticTrace.Step43

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step43 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(-61110660047953 : ℚ) / 1152921504606846976, (-26063699964381 : ℚ) / 576460752303423488⟩, ⟨(15968211069011 : ℚ) / 576460752303423488, (38501259196647 : ℚ) / 1152921504606846976⟩, ⟨(-21945654428865 : ℚ) / 576460752303423488, (-37077558841955 : ℚ) / 1152921504606846976⟩], ![⟨(280418619445209 : ℚ) / 1152921504606846976, (166904524785709 : ℚ) / 576460752303423488⟩, ⟨(175409096863387 : ℚ) / 576460752303423488, (105350319962405 : ℚ) / 288230376151711744⟩, ⟨(406603968928149 : ℚ) / 576460752303423488, (415345769314857 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts M0QuadraticTrace.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
