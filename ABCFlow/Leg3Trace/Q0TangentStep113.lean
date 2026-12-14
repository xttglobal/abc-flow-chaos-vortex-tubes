/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState114
import ABCFlow.Leg3Data.Q0TangentState113
import ABCFlow.Leg3Trace.Q0Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(28845232331791 : ℚ) / 576460752303423488, (73873724727437 : ℚ) / 1152921504606846976⟩, ⟨(-179997779805787 : ℚ) / 1152921504606846976, (-72203026589233 : ℚ) / 576460752303423488⟩, ⟨(-135050038332271 : ℚ) / 576460752303423488, (-124527870963711 : ℚ) / 576460752303423488⟩], ![⟨(342923296518709 : ℚ) / 1152921504606846976, (416530052044289 : ℚ) / 1152921504606846976⟩, ⟨(-354145484515185 : ℚ) / 576460752303423488, (-273146663782969 : ℚ) / 576460752303423488⟩, ⟨(-280205370659181 : ℚ) / 288230376151711744, (-520175653292035 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg3Trace.Q0.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
