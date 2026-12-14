/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState176
import ABCFlow.Leg6Data.Q0TangentState175
import ABCFlow.Leg6Trace.Q0Step175

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step175 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step175
  inputBox := box175
  outputBox := box176
  tubeBox := ![![⟨(-145871583930133 : ℚ) / 1152921504606846976, (-57738798959537 : ℚ) / 576460752303423488⟩, ⟨(1667434006565 : ℚ) / 9007199254740992, (277166461433491 : ℚ) / 1152921504606846976⟩, ⟨(399909799232683 : ℚ) / 1152921504606846976, (436174660562669 : ℚ) / 1152921504606846976⟩], ![⟨(490559690247345 : ℚ) / 1152921504606846976, (73305800897877 : ℚ) / 144115188075855872⟩, ⟨(-351041392293675 : ℚ) / 576460752303423488, (-500197087876981 : ℚ) / 1152921504606846976⟩, ⟨(-1110498437119953 : ℚ) / 1152921504606846976, (-63095802490609 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step175_accepted : step175.check = true := by
  apply step175.check_of_parts ABCFlow.Leg6Trace.Q0.step175_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
