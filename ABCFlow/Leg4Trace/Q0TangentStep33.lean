/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState34
import ABCFlow.Leg4Data.Q0TangentState33
import ABCFlow.Leg4Trace.Q0Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(5544184866413 : ℚ) / 576460752303423488, (12782324882009 : ℚ) / 1152921504606846976⟩, ⟨(-2634667184825 : ℚ) / 576460752303423488, (-4249193259221 : ℚ) / 1152921504606846976⟩, ⟨(8252283860223 : ℚ) / 1152921504606846976, (9326711817493 : ℚ) / 1152921504606846976⟩], ![⟨(3757861191219 : ℚ) / 144115188075855872, (40606759051827 : ℚ) / 1152921504606846976⟩, ⟨(-781310806825511 : ℚ) / 1152921504606846976, (-772707771992449 : ℚ) / 1152921504606846976⟩, ⟨(-697129425169543 : ℚ) / 1152921504606846976, (-691570436008879 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg4Trace.Q0.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
