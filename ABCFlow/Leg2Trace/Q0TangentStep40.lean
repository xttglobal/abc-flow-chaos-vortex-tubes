/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState41
import ABCFlow.Leg2Data.Q0TangentState40
import ABCFlow.Leg2Trace.Q0Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(35337527958145 : ℚ) / 1152921504606846976, (20597082475239 : ℚ) / 576460752303423488⟩, ⟨(-24167973380461 : ℚ) / 1152921504606846976, (-19953914543653 : ℚ) / 1152921504606846976⟩, ⟨(24185525101057 : ℚ) / 1152921504606846976, (28165872924241 : ℚ) / 1152921504606846976⟩], ![⟨(89678752877579 : ℚ) / 576460752303423488, (53546733697497 : ℚ) / 288230376151711744⟩, ⟨(-6354072878719 : ℚ) / 9007199254740992, (-403253380792641 : ℚ) / 576460752303423488⟩, ⟨(-534259655681757 : ℚ) / 1152921504606846976, (-488612064033531 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg2Trace.Q0.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
