/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState41
import ABCFlow.Leg4Data.Q0TangentState40
import ABCFlow.Leg4Trace.Q0Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(30999493245099 : ℚ) / 1152921504606846976, (9035333864903 : ℚ) / 288230376151711744⟩, ⟨(-10585068365767 : ℚ) / 576460752303423488, (-8741105577341 : ℚ) / 576460752303423488⟩, ⟨(21267185226995 : ℚ) / 1152921504606846976, (24779941783307 : ℚ) / 1152921504606846976⟩], ![⟨(2216388843931 : ℚ) / 18014398509481984, (42542031503775 : ℚ) / 288230376151711744⟩, ⟨(-391647751273571 : ℚ) / 576460752303423488, (-195315541456465 : ℚ) / 288230376151711744⟩, ⟨(-560667309769583 : ℚ) / 1152921504606846976, (-519886436429305 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg4Trace.Q0.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
