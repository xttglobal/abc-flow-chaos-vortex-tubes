/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState8
import ABCFlow.Leg3Data.Q1TangentState7
import ABCFlow.Leg3Trace.Q1Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-317406636323 : ℚ) / 1152921504606846976, (-171421938867 : ℚ) / 1152921504606846976⟩, ⟨(-1609114400721 : ℚ) / 1152921504606846976, (-372879314115 : ℚ) / 288230376151711744⟩, ⟨(259133204185 : ℚ) / 288230376151711744, (1112244107175 : ℚ) / 1152921504606846976⟩], ![⟨(-333468840941475 : ℚ) / 1152921504606846976, (-310942071064195 : ℚ) / 1152921504606846976⟩, ⟨(-178562268196991 : ℚ) / 1152921504606846976, (-138287895634099 : ℚ) / 1152921504606846976⟩, ⟨(-36618769194919 : ℚ) / 288230376151711744, (-59847689612471 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.Leg3Trace.Q1.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
