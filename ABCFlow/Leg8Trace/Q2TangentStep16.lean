/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState17
import ABCFlow.Leg8Data.Q2TangentState16
import ABCFlow.Leg8Trace.Q2Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(765016741541 : ℚ) / 576460752303423488, (1779485149417 : ℚ) / 1152921504606846976⟩, ⟨(-293974301513 : ℚ) / 576460752303423488, (-475703529651 : ℚ) / 1152921504606846976⟩, ⟨(124797902041 : ℚ) / 72057594037927936, (2165002154853 : ℚ) / 1152921504606846976⟩], ![⟨(-64209753906985 : ℚ) / 576460752303423488, (-110639297659713 : ℚ) / 1152921504606846976⟩, ⟨(-431877624858613 : ℚ) / 1152921504606846976, (-202300862560999 : ℚ) / 576460752303423488⟩, ⟨(-199719121799815 : ℚ) / 576460752303423488, (-371851238160961 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.Leg8Trace.Q2.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
