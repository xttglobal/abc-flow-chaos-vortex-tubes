/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState4
import ABCFlow.Leg7Data.Q3TangentState3
import ABCFlow.Leg7Trace.Q3Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-48659386565 : ℚ) / 72057594037927936, (-724392698455 : ℚ) / 1152921504606846976⟩, ⟨(-1035228057315 : ℚ) / 576460752303423488, (-997909080787 : ℚ) / 576460752303423488⟩, ⟨(328706179355 : ℚ) / 576460752303423488, (217584837353 : ℚ) / 288230376151711744⟩], ![⟨(-93846416745377 : ℚ) / 288230376151711744, (-371017846645181 : ℚ) / 1152921504606846976⟩, ⟨(-3255621321241 : ℚ) / 576460752303423488, (41868604545395 : ℚ) / 1152921504606846976⟩, ⟨(-948037221645 : ℚ) / 18014398509481984, (-43369370060419 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg7Trace.Q3.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
