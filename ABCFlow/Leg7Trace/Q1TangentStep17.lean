/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState18
import ABCFlow.Leg7Data.Q1TangentState17
import ABCFlow.Leg7Trace.Q1Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(1678841645619 : ℚ) / 1152921504606846976, (241214317517 : ℚ) / 144115188075855872⟩, ⟨(-254865341813 : ℚ) / 576460752303423488, (-52868419501 : ℚ) / 144115188075855872⟩, ⟨(1008957919465 : ℚ) / 576460752303423488, (1098559141979 : ℚ) / 576460752303423488⟩], ![⟨(-111673839514459 : ℚ) / 1152921504606846976, (-95821737788729 : ℚ) / 1152921504606846976⟩, ⟨(-465897300775809 : ℚ) / 1152921504606846976, (-436515257543199 : ℚ) / 1152921504606846976⟩, ⟨(-54960176297959 : ℚ) / 144115188075855872, (-6421367244473 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg7Trace.Q1.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
