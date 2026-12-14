/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState74
import ABCFlow.Leg3Data.Q1TangentState73
import ABCFlow.Leg3Trace.Q1Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(200122398430161 : ℚ) / 1152921504606846976, (113705106883857 : ℚ) / 576460752303423488⟩, ⟨(-228669663877669 : ℚ) / 1152921504606846976, (-205352364311587 : ℚ) / 1152921504606846976⟩, ⟨(-21713545244857 : ℚ) / 1152921504606846976, (8593464058861 : ℚ) / 576460752303423488⟩], ![⟨(993634697009035 : ℚ) / 1152921504606846976, (590937791235861 : ℚ) / 576460752303423488⟩, ⟨(-1450200241777387 : ℚ) / 1152921504606846976, (-1267222619918461 : ℚ) / 1152921504606846976⟩, ⟨(316301652269963 : ℚ) / 1152921504606846976, (538837660950589 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg3Trace.Q1.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
