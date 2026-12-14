/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState89
import ABCFlow.Leg4Data.Q1TangentState88
import ABCFlow.Leg4Trace.Q1Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(5269798063011 : ℚ) / 288230376151711744, (21502597341177 : ℚ) / 576460752303423488⟩, ⟨(-502944818274313 : ℚ) / 1152921504606846976, (-440896673622999 : ℚ) / 1152921504606846976⟩, ⟨(-553187038613943 : ℚ) / 1152921504606846976, (-492398428972423 : ℚ) / 1152921504606846976⟩], ![⟨(386371550393 : ℚ) / 72057594037927936, (41427527569011 : ℚ) / 576460752303423488⟩, ⟨(-225869015613677 : ℚ) / 144115188075855872, (-1590673821255505 : ℚ) / 1152921504606846976⟩, ⟨(-445210587186733 : ℚ) / 288230376151711744, (-776793470116081 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg4Trace.Q1.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
