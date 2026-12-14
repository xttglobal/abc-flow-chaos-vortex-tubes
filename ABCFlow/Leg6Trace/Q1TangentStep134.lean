/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState135
import ABCFlow.Leg6Data.Q1TangentState134
import ABCFlow.Leg6Trace.Q1Step134

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step134 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step134
  inputBox := box134
  outputBox := box135
  tubeBox := ![![⟨(-391904703051603 : ℚ) / 1152921504606846976, (-86662766441761 : ℚ) / 288230376151711744⟩, ⟨(86721425863173 : ℚ) / 288230376151711744, (382541801708503 : ℚ) / 1152921504606846976⟩, ⟨(2308630105699 : ℚ) / 144115188075855872, (85581278571097 : ℚ) / 1152921504606846976⟩], ![⟨(1077802633237541 : ℚ) / 1152921504606846976, (656646247687117 : ℚ) / 576460752303423488⟩, ⟨(-1749769429930513 : ℚ) / 1152921504606846976, (-1524005761848321 : ℚ) / 1152921504606846976⟩, ⟨(209546018877111 : ℚ) / 576460752303423488, (683118188351965 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step134_accepted : step134.check = true := by
  apply step134.check_of_parts ABCFlow.Leg6Trace.Q1.step134_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
