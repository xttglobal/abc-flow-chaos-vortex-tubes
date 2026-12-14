/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState61
import ABCFlow.N0ReturnData.Q1TangentState60
import ABCFlow.N0ReturnTrace.Q1Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(323153396668171 : ℚ) / 576460752303423488, (691982755425211 : ℚ) / 1152921504606846976⟩, ⟨(-317858606641929 : ℚ) / 576460752303423488, (-292966106172001 : ℚ) / 576460752303423488⟩, ⟨(497937497484191 : ℚ) / 1152921504606846976, (533375157428837 : ℚ) / 1152921504606846976⟩], ![⟨(885590956248153 : ℚ) / 288230376151711744, (475165548049993 : ℚ) / 144115188075855872⟩, ⟨(-3918270398158477 : ℚ) / 1152921504606846976, (-1820123536257721 : ℚ) / 576460752303423488⟩, ⟨(709918821026431 : ℚ) / 288230376151711744, (3093588152624077 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.N0ReturnTrace.Q1.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
