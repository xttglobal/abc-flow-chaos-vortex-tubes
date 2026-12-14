/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState168
import ABCFlow.Leg6Data.Q3TangentState167
import ABCFlow.Leg6Trace.Q3Step167

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step167 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step167
  inputBox := box167
  outputBox := box168
  tubeBox := ![![⟨(63033747756015 : ℚ) / 1152921504606846976, (53475245874767 : ℚ) / 576460752303423488⟩, ⟨(742695488193247 : ℚ) / 1152921504606846976, (870816157012371 : ℚ) / 1152921504606846976⟩, ⟨(407875518895747 : ℚ) / 576460752303423488, (950453083976617 : ℚ) / 1152921504606846976⟩], ![⟨(-43380417468783 : ℚ) / 1152921504606846976, (10010219944763 : ℚ) / 144115188075855872⟩, ⟨(-1129904152262049 : ℚ) / 576460752303423488, (-1904438471550471 : ℚ) / 1152921504606846976⟩, ⟨(-2266014076870063 : ℚ) / 1152921504606846976, (-953666654236139 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step167_accepted : step167.check = true := by
  apply step167.check_of_parts ABCFlow.Leg6Trace.Q3.step167_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
