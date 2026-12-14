/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState30
import ABCFlow.Leg2Data.Q1TangentState29
import ABCFlow.Leg2Trace.Q1Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(3655918172309 : ℚ) / 576460752303423488, (8363306028591 : ℚ) / 1152921504606846976⟩, ⟨(-2444369871031 : ℚ) / 1152921504606846976, (-1916181453913 : ℚ) / 1152921504606846976⟩, ⟨(1501743056545 : ℚ) / 288230376151711744, (6689603707919 : ℚ) / 1152921504606846976⟩], ![⟨(2085234516493 : ℚ) / 576460752303423488, (12780706985833 : ℚ) / 1152921504606846976⟩, ⟨(-747728037578097 : ℚ) / 1152921504606846976, (-728943658628415 : ℚ) / 1152921504606846976⟩, ⟨(-85443926869101 : ℚ) / 144115188075855872, (-669910136009755 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg2Trace.Q1.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
