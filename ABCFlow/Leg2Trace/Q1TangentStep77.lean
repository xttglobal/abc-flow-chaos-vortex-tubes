/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState78
import ABCFlow.Leg2Data.Q1TangentState77
import ABCFlow.Leg2Trace.Q1Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(36909421836193 : ℚ) / 288230376151711744, (40663046925869 : ℚ) / 288230376151711744⟩, ⟨(-49669067188257 : ℚ) / 288230376151711744, (-195366542614193 : ℚ) / 1152921504606846976⟩, ⟨(-77232382019993 : ℚ) / 576460752303423488, (-122897707314637 : ℚ) / 1152921504606846976⟩], ![⟨(292725116965269 : ℚ) / 576460752303423488, (85438788295631 : ℚ) / 144115188075855872⟩, ⟨(-1053417860898449 : ℚ) / 1152921504606846976, (-992402469491895 : ℚ) / 1152921504606846976⟩, ⟨(-336403335644137 : ℚ) / 1152921504606846976, (-180631372619281 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg2Trace.Q1.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
