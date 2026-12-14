/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState124
import ABCFlow.Leg8Data.Q2TangentState123
import ABCFlow.Leg8Trace.Q2Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(376164867442255 : ℚ) / 1152921504606846976, (55911222507749 : ℚ) / 144115188075855872⟩, ⟨(113009511267549 : ℚ) / 576460752303423488, (300976300318261 : ℚ) / 1152921504606846976⟩, ⟨(-268135705982513 : ℚ) / 576460752303423488, (-466188311285613 : ℚ) / 1152921504606846976⟩], ![⟨(48436318466369 : ℚ) / 36028797018963968, (116520574257027 : ℚ) / 72057594037927936⟩, ⟨(515597562467677 : ℚ) / 576460752303423488, (1356164973076297 : ℚ) / 1152921504606846976⟩, ⟨(-2214519114607965 : ℚ) / 1152921504606846976, (-1885689146243423 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg8Trace.Q2.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
