/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState43
import ABCFlow.Leg2Data.Q1TangentState42
import ABCFlow.Leg2Trace.Q1Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(1500241022027 : ℚ) / 36028797018963968, (56096941493359 : ℚ) / 1152921504606846976⟩, ⟨(-17606180947567 : ℚ) / 576460752303423488, (-7289727820671 : ℚ) / 288230376151711744⟩, ⟨(32860495515755 : ℚ) / 1152921504606846976, (19264398396803 : ℚ) / 576460752303423488⟩], ![⟨(254233538710077 : ℚ) / 1152921504606846976, (37790565267129 : ℚ) / 144115188075855872⟩, ⟨(-837782717256709 : ℚ) / 1152921504606846976, (-411250221303217 : ℚ) / 576460752303423488⟩, ⟨(-437219241105603 : ℚ) / 1152921504606846976, (-377033433078053 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg2Trace.Q1.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
