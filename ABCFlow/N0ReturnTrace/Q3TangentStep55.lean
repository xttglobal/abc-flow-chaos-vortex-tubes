/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState56
import ABCFlow.N0ReturnData.Q3TangentState55
import ABCFlow.N0ReturnTrace.Q3Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(387001172683131 : ℚ) / 1152921504606846976, (443661647943957 : ℚ) / 1152921504606846976⟩, ⟨(-94168368935633 : ℚ) / 288230376151711744, (-161310126852747 : ℚ) / 576460752303423488⟩, ⟨(293633971590279 : ℚ) / 1152921504606846976, (338876959128251 : ℚ) / 1152921504606846976⟩], ![⟨(529680158854901 : ℚ) / 288230376151711744, (1220423263501733 : ℚ) / 576460752303423488⟩, ⟨(-2516792079128063 : ℚ) / 1152921504606846976, (-1108207913950573 : ℚ) / 576460752303423488⟩, ⟨(366090332181721 : ℚ) / 288230376151711744, (883720381675203 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.N0ReturnTrace.Q3.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
