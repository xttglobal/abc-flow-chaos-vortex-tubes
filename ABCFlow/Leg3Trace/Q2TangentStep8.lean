/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState9
import ABCFlow.Leg3Data.Q2TangentState8
import ABCFlow.Leg3Trace.Q2Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-43394472951 : ℚ) / 288230376151711744, (-5597113119 : ℚ) / 576460752303423488⟩, ⟨(-186867427493 : ℚ) / 144115188075855872, (-1356098467925 : ℚ) / 1152921504606846976⟩, ⟨(1094642276829 : ℚ) / 1152921504606846976, (35894984863 : ℚ) / 36028797018963968⟩], ![⟨(-311394173481675 : ℚ) / 1152921504606846976, (-286257898919751 : ℚ) / 1152921504606846976⟩, ⟨(-211850165746901 : ℚ) / 1152921504606846976, (-175119307230805 : ℚ) / 1152921504606846976⟩, ⟨(-87193797424597 : ℚ) / 576460752303423488, (-146211312315647 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.Leg3Trace.Q2.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
