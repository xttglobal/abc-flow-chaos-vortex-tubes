/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState85
import ABCFlow.Leg6Data.Q0TangentState84
import ABCFlow.Leg6Trace.Q0Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(-513821987107 : ℚ) / 36028797018963968, (-15086515826223 : ℚ) / 1152921504606846976⟩, ⟨(-59331742761433 : ℚ) / 1152921504606846976, (-14755776816067 : ℚ) / 288230376151711744⟩, ⟨(-3193842025757 : ℚ) / 72057594037927936, (-23268683660907 : ℚ) / 576460752303423488⟩], ![⟨(-65399351289343 : ℚ) / 1152921504606846976, (-22841054209583 : ℚ) / 576460752303423488⟩, ⟨(-223147966760567 : ℚ) / 288230376151711744, (-871378112040419 : ℚ) / 1152921504606846976⟩, ⟨(-364757844971243 : ℚ) / 576460752303423488, (-338030091560843 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg6Trace.Q0.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
