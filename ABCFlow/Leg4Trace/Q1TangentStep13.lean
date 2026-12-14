/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState14
import ABCFlow.Leg4Data.Q1TangentState13
import ABCFlow.Leg4Trace.Q1Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(646564749873 : ℚ) / 1152921504606846976, (817075197727 : ℚ) / 1152921504606846976⟩, ⟨(-749233233775 : ℚ) / 1152921504606846976, (-622856597031 : ℚ) / 1152921504606846976⟩, ⟨(625442279489 : ℚ) / 576460752303423488, (1326594511265 : ℚ) / 1152921504606846976⟩], ![⟨(-23521874323039 : ℚ) / 144115188075855872, (-20604909275573 : ℚ) / 144115188075855872⟩, ⟨(-350599320658631 : ℚ) / 1152921504606846976, (-80905185796379 : ℚ) / 288230376151711744⟩, ⟨(-79284526344825 : ℚ) / 288230376151711744, (-9026822727163 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg4Trace.Q1.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
