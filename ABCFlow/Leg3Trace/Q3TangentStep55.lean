/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState56
import ABCFlow.Leg3Data.Q3TangentState55
import ABCFlow.Leg3Trace.Q3Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(336338638312119 : ℚ) / 1152921504606846976, (385953700428101 : ℚ) / 1152921504606846976⟩, ⟨(-327455398486187 : ℚ) / 1152921504606846976, (-280207852997593 : ℚ) / 1152921504606846976⟩, ⟨(127768965260183 : ℚ) / 576460752303423488, (9225951116155 : ℚ) / 36028797018963968⟩], ![⟨(1040932604008743 : ℚ) / 576460752303423488, (2400922426594021 : ℚ) / 1152921504606846976⟩, ⟨(-1239367283103809 : ℚ) / 576460752303423488, (-2182008968733259 : ℚ) / 1152921504606846976⟩, ⟨(358874709762131 : ℚ) / 288230376151711744, (1736083642506705 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg3Trace.Q3.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
