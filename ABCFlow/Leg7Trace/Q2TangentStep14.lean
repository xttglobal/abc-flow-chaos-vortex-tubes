/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState15
import ABCFlow.Leg7Data.Q2TangentState14
import ABCFlow.Leg7Trace.Q2Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(1006764874455 : ℚ) / 1152921504606846976, (1221824158895 : ℚ) / 1152921504606846976⟩, ⟨(-822329095199 : ℚ) / 1152921504606846976, (-85281511479 : ℚ) / 144115188075855872⟩, ⟨(1619260728491 : ℚ) / 1152921504606846976, (1730213592971 : ℚ) / 1152921504606846976⟩], ![⟨(-82300534641951 : ℚ) / 576460752303423488, (-71616705868275 : ℚ) / 576460752303423488⟩, ⟨(-189703545023767 : ℚ) / 576460752303423488, (-43921417600211 : ℚ) / 144115188075855872⟩, ⟨(-177164378287831 : ℚ) / 576460752303423488, (-20368675648735 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg7Trace.Q2.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
