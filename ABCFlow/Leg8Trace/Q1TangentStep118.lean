/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState119
import ABCFlow.Leg8Data.Q1TangentState118
import ABCFlow.Leg8Trace.Q1Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(43544185049057 : ℚ) / 288230376151711744, (26041314250827 : ℚ) / 144115188075855872⟩, ⟨(-25436171815687 : ℚ) / 1152921504606846976, (10482852538469 : ℚ) / 576460752303423488⟩, ⟨(-326747373824545 : ℚ) / 1152921504606846976, (-304272417089795 : ℚ) / 1152921504606846976⟩], ![⟨(367502248437081 : ℚ) / 576460752303423488, (881602734748523 : ℚ) / 1152921504606846976⟩, ⟨(14271312818801 : ℚ) / 1152921504606846976, (3211763093681 : ℚ) / 18014398509481984⟩, ⟨(-1267571207810733 : ℚ) / 1152921504606846976, (-143259453011447 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg8Trace.Q1.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
