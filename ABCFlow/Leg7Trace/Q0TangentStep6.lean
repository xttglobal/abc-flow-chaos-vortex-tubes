/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState7
import ABCFlow.Leg7Data.Q0TangentState6
import ABCFlow.Leg7Trace.Q0Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-4143529967 : ℚ) / 9007199254740992, (-96117976649 : ℚ) / 288230376151711744⟩, ⟨(-249373525977 : ℚ) / 144115188075855872, (-118534767087 : ℚ) / 72057594037927936⟩, ⟨(1111544978577 : ℚ) / 1152921504606846976, (1230422106321 : ℚ) / 1152921504606846976⟩], ![⟨(-348775044142923 : ℚ) / 1152921504606846976, (-165100998583027 : ℚ) / 576460752303423488⟩, ⟨(-34350999798703 : ℚ) / 288230376151711744, (-93801707186461 : ℚ) / 1152921504606846976⟩, ⟨(-63878949682657 : ℚ) / 576460752303423488, (-102606609434353 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg7Trace.Q0.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
