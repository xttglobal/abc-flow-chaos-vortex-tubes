/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState55
import ABCFlow.Leg4Data.Q2TangentState54
import ABCFlow.Leg4Trace.Q2Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(279424683267427 : ℚ) / 1152921504606846976, (162482694224325 : ℚ) / 576460752303423488⟩, ⟨(-134515358668493 : ℚ) / 576460752303423488, (-227069636420389 : ℚ) / 1152921504606846976⟩, ⟨(212813740392009 : ℚ) / 1152921504606846976, (249656608192029 : ℚ) / 1152921504606846976⟩], ![⟨(1496565816256653 : ℚ) / 1152921504606846976, (1751652245437963 : ℚ) / 1152921504606846976⟩, ⟨(-938498901940645 : ℚ) / 576460752303423488, (-826186471029355 : ℚ) / 576460752303423488⟩, ⟨(462593327709569 : ℚ) / 576460752303423488, (1170944859569423 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg4Trace.Q2.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
