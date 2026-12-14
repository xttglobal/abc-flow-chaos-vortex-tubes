/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState27
import ABCFlow.Leg4Data.Q2TangentState26
import ABCFlow.Leg4Trace.Q2Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(4332209803629 : ℚ) / 1152921504606846976, (4928472097903 : ℚ) / 1152921504606846976⟩, ⟨(-509296698661 : ℚ) / 576460752303423488, (-98025359763 : ℚ) / 144115188075855872⟩, ⟨(482511769949 : ℚ) / 144115188075855872, (2135634041549 : ℚ) / 576460752303423488⟩], ![⟨(-23837197015943 : ℚ) / 1152921504606846976, (-8273494967855 : ℚ) / 576460752303423488⟩, ⟨(-691459271196535 : ℚ) / 1152921504606846976, (-667671408552835 : ℚ) / 1152921504606846976⟩, ⟨(-162054464101253 : ℚ) / 288230376151711744, (-626672979090529 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg4Trace.Q2.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
