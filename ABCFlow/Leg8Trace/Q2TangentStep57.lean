/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState58
import ABCFlow.Leg8Data.Q2TangentState57
import ABCFlow.Leg8Trace.Q2Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(33229903887683 : ℚ) / 72057594037927936, (595825898093963 : ℚ) / 1152921504606846976⟩, ⟨(-522810677340553 : ℚ) / 1152921504606846976, (-458688280084817 : ℚ) / 1152921504606846976⟩, ⟨(203909730506325 : ℚ) / 576460752303423488, (459136935684483 : ℚ) / 1152921504606846976⟩], ![⟨(2741649118085801 : ℚ) / 1152921504606846976, (1542525226149147 : ℚ) / 576460752303423488⟩, ⟨(-49174578951873 : ℚ) / 18014398509481984, (-2809140059284159 : ℚ) / 1152921504606846976⟩, ⟨(2051343022174555 : ℚ) / 1152921504606846976, (2374857607998575 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.Leg8Trace.Q2.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
