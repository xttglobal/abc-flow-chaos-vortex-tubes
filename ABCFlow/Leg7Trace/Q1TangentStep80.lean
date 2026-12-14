/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState81
import ABCFlow.Leg7Data.Q1TangentState80
import ABCFlow.Leg7Trace.Q1Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(38604387542549 : ℚ) / 288230376151711744, (169562339396681 : ℚ) / 1152921504606846976⟩, ⟨(-262965211788851 : ℚ) / 1152921504606846976, (-31140908651341 : ℚ) / 144115188075855872⟩, ⟨(-129318456739067 : ℚ) / 576460752303423488, (-13780394566509 : ℚ) / 72057594037927936⟩], ![⟨(16008540552407 : ℚ) / 36028797018963968, (149695605178513 : ℚ) / 288230376151711744⟩, ⟨(-1142941231915521 : ℚ) / 1152921504606846976, (-279272094813835 : ℚ) / 288230376151711744⟩, ⟨(-671711557426151 : ℚ) / 1152921504606846976, (-127161111651611 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg7Trace.Q1.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
