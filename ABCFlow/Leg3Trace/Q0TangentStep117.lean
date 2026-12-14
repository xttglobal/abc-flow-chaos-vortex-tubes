/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState118
import ABCFlow.Leg3Data.Q0TangentState117
import ABCFlow.Leg3Trace.Q0Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(61163905294207 : ℚ) / 576460752303423488, (73098389271467 : ℚ) / 576460752303423488⟩, ⟨(-54688420529357 : ℚ) / 1152921504606846976, (-9426225626495 : ℚ) / 576460752303423488⟩, ⟨(-127349055267755 : ℚ) / 576460752303423488, (-60879119326903 : ℚ) / 288230376151711744⟩], ![⟨(624427083873357 : ℚ) / 1152921504606846976, (372320722776279 : ℚ) / 576460752303423488⟩, ⟨(-18037090012417 : ℚ) / 144115188075855872, (30678023289517 : ℚ) / 1152921504606846976⟩, ⟨(-72264635767845 : ℚ) / 72057594037927936, (-1073977920062391 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg3Trace.Q0.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
