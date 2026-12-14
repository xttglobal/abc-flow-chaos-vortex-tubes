/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState113
import ABCFlow.Leg4Data.Q0TangentState112
import ABCFlow.Leg4Trace.Q0Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(11824398079303 : ℚ) / 576460752303423488, (43389837086891 : ℚ) / 1152921504606846976⟩, ⟨(-318558313473661 : ℚ) / 1152921504606846976, (-66846989040849 : ℚ) / 288230376151711744⟩, ⟨(-390969714913745 : ℚ) / 1152921504606846976, (-347323040028109 : ℚ) / 1152921504606846976⟩], ![⟨(88427304953745 : ℚ) / 576460752303423488, (123617807023435 : ℚ) / 576460752303423488⟩, ⟨(-68518015156755 : ℚ) / 72057594037927936, (-905053686718417 : ℚ) / 1152921504606846976⟩, ⟨(-1339586194703803 : ℚ) / 1152921504606846976, (-594073863927635 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg4Trace.Q0.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
