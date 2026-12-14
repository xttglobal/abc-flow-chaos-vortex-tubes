/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState52
import ABCFlow.Leg4Data.Q2TangentState51
import ABCFlow.Leg4Trace.Q2Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(174825647399003 : ℚ) / 1152921504606846976, (102467404129477 : ℚ) / 576460752303423488⟩, ⟨(-160202794209939 : ℚ) / 1152921504606846976, (-33469297863861 : ℚ) / 288230376151711744⟩, ⟨(64662620972213 : ℚ) / 576460752303423488, (76583895454683 : ℚ) / 576460752303423488⟩], ![⟨(461831141354637 : ℚ) / 576460752303423488, (545637191188217 : ℚ) / 576460752303423488⟩, ⟨(-657340796807631 : ℚ) / 576460752303423488, (-1184043026022205 : ℚ) / 1152921504606846976⟩, ⟨(354441907698457 : ℚ) / 1152921504606846976, (523126583532969 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg4Trace.Q2.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
