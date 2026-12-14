/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState74
import ABCFlow.Leg7Data.Q3TangentState73
import ABCFlow.Leg7Trace.Q3Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(288255343954371 : ℚ) / 1152921504606846976, (330060133804269 : ℚ) / 1152921504606846976⟩, ⟨(-326819216609365 : ℚ) / 1152921504606846976, (-289097867945017 : ℚ) / 1152921504606846976⟩, ⟨(8723991151045 : ℚ) / 576460752303423488, (72693203429033 : ℚ) / 1152921504606846976⟩], ![⟨(1290740613974721 : ℚ) / 1152921504606846976, (1539980232699143 : ℚ) / 1152921504606846976⟩, ⟨(-458977307070535 : ℚ) / 288230376151711744, (-1588837554771541 : ℚ) / 1152921504606846976⟩, ⟨(141834906802449 : ℚ) / 288230376151711744, (105876020986313 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg7Trace.Q3.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
