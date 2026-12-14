/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState32
import ABCFlow.Leg8Data.Q1TangentState31
import ABCFlow.Leg8Trace.Q1Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(10905056360161 : ℚ) / 1152921504606846976, (1564913972963 : ℚ) / 144115188075855872⟩, ⟨(-1099712040865 : ℚ) / 288230376151711744, (-3501598022235 : ℚ) / 1152921504606846976⟩, ⟨(1063062022113 : ℚ) / 144115188075855872, (4765047022913 : ℚ) / 576460752303423488⟩], ![⟨(21651418090257 : ℚ) / 1152921504606846976, (31746649143537 : ℚ) / 1152921504606846976⟩, ⟨(-778881238117437 : ℚ) / 1152921504606846976, (-382043781535659 : ℚ) / 576460752303423488⟩, ⟨(-174670145529141 : ℚ) / 288230376151711744, (-691446066853817 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg8Trace.Q1.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
