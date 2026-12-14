/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState78
import ABCFlow.Leg4Data.Q3TangentState77
import ABCFlow.Leg4Trace.Q3Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(10586646344259 : ℚ) / 72057594037927936, (188385135435369 : ℚ) / 1152921504606846976⟩, ⟨(-52935397364815 : ℚ) / 288230376151711744, (-50296659263473 : ℚ) / 288230376151711744⟩, ⟨(-14178744829641 : ℚ) / 144115188075855872, (-78362468737559 : ℚ) / 1152921504606846976⟩], ![⟨(331986997101155 : ℚ) / 576460752303423488, (390356565262101 : ℚ) / 576460752303423488⟩, ⟨(-1076965010580201 : ℚ) / 1152921504606846976, (-245282554163557 : ℚ) / 288230376151711744⟩, ⟨(-113471892835331 : ℚ) / 1152921504606846976, (25592422977971 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg4Trace.Q3.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
