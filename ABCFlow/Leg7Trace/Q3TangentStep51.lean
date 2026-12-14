/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState52
import ABCFlow.Leg7Data.Q3TangentState51
import ABCFlow.Leg7Trace.Q3Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(25330206644333 : ℚ) / 144115188075855872, (59334786448731 : ℚ) / 288230376151711744⟩, ⟨(-91235448269295 : ℚ) / 576460752303423488, (-152452970555653 : ℚ) / 1152921504606846976⟩, ⟨(73377740483453 : ℚ) / 576460752303423488, (86818018149163 : ℚ) / 576460752303423488⟩], ![⟨(265155481918827 : ℚ) / 288230376151711744, (625802111217251 : ℚ) / 576460752303423488⟩, ⟨(-1504239385114443 : ℚ) / 1152921504606846976, (-1356696959803101 : ℚ) / 1152921504606846976⟩, ⟨(375182086188587 : ℚ) / 1152921504606846976, (564308890040559 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg7Trace.Q3.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
