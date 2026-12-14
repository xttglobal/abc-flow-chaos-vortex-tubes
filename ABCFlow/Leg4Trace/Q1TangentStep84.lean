/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState85
import ABCFlow.Leg4Data.Q1TangentState84
import ABCFlow.Leg4Trace.Q1Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(90347370675241 : ℚ) / 1152921504606846976, (103215021208443 : ℚ) / 1152921504606846976⟩, ⟨(-38391696651829 : ℚ) / 144115188075855872, (-68955690412551 : ℚ) / 288230376151711744⟩, ⟨(-349181202023475 : ℚ) / 1152921504606846976, (-309470068916727 : ℚ) / 1152921504606846976⟩], ![⟨(255056957285729 : ℚ) / 1152921504606846976, (311515006987333 : ℚ) / 1152921504606846976⟩, ⟨(-1174485608849475 : ℚ) / 1152921504606846976, (-536891135029589 : ℚ) / 576460752303423488⟩, ⟨(-1050273826906403 : ℚ) / 1152921504606846976, (-223865598178079 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg4Trace.Q1.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
