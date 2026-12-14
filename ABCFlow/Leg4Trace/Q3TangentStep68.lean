/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState69
import ABCFlow.Leg4Data.Q3TangentState68
import ABCFlow.Leg4Trace.Q3Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(56999963560095 : ℚ) / 144115188075855872, (513610133082985 : ℚ) / 1152921504606846976⟩, ⟨(-497732046842489 : ℚ) / 1152921504606846976, (-110811925866641 : ℚ) / 288230376151711744⟩, ⟨(4455466878739 : ℚ) / 18014398509481984, (1358868188389 : ℚ) / 4503599627370496⟩], ![⟨(2356302647502953 : ℚ) / 1152921504606846976, (2701760229736089 : ℚ) / 1152921504606846976⟩, ⟨(-2949802363765737 : ℚ) / 1152921504606846976, (-2606748700299205 : ℚ) / 1152921504606846976⟩, ⟨(940658319188817 : ℚ) / 576460752303423488, (2215355247114109 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg4Trace.Q3.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
