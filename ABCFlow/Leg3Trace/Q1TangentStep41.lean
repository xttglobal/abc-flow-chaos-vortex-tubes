/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState42
import ABCFlow.Leg3Data.Q1TangentState41
import ABCFlow.Leg3Trace.Q1Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(38318190600479 : ℚ) / 1152921504606846976, (22362270673105 : ℚ) / 576460752303423488⟩, ⟨(-27166392061859 : ℚ) / 1152921504606846976, (-2808280988899 : ℚ) / 144115188075855872⟩, ⟨(26202604539685 : ℚ) / 1152921504606846976, (1914091387649 : ℚ) / 72057594037927936⟩], ![⟨(209857332844103 : ℚ) / 1152921504606846976, (250057580448013 : ℚ) / 1152921504606846976⟩, ⟨(-25628141428435 : ℚ) / 36028797018963968, (-810325479243347 : ℚ) / 1152921504606846976⟩, ⟨(-492366059995519 : ℚ) / 1152921504606846976, (-27519117752985 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg3Trace.Q1.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
