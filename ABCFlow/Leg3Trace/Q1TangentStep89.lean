/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState90
import ABCFlow.Leg3Data.Q1TangentState89
import ABCFlow.Leg3Trace.Q1Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-11725889353959 : ℚ) / 288230376151711744, (-4770621332757 : ℚ) / 288230376151711744⟩, ⟨(-621469581115929 : ℚ) / 1152921504606846976, (-546056580255463 : ℚ) / 1152921504606846976⟩, ⟨(-164637174664487 : ℚ) / 288230376151711744, (-146765464413173 : ℚ) / 288230376151711744⟩], ![⟨(-62585872637795 : ℚ) / 288230376151711744, (-72501304543103 : ℚ) / 576460752303423488⟩, ⟨(-2573962765944089 : ℚ) / 1152921504606846976, (-1132063288795617 : ℚ) / 576460752303423488⟩, ⟨(-1266873641782391 : ℚ) / 576460752303423488, (-2227103124153237 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg3Trace.Q1.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
