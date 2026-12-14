/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState29
import ABCFlow.Leg2Data.Q3TangentState28
import ABCFlow.Leg2Trace.Q3Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(6403457751289 : ℚ) / 1152921504606846976, (3655036236395 : ℚ) / 576460752303423488⟩, ⟨(-935079791 : ℚ) / 562949953421312, (-186172683613 : ℚ) / 144115188075855872⟩, ⟨(5407192223123 : ℚ) / 1152921504606846976, (6005746223191 : ℚ) / 1152921504606846976⟩], ![⟨(-1844898157359 : ℚ) / 576460752303423488, (4490598845595 : ℚ) / 1152921504606846976⟩, ⟨(-732250373176379 : ℚ) / 1152921504606846976, (-711412105719253 : ℚ) / 1152921504606846976⟩, ⟨(-337015313122617 : ℚ) / 576460752303423488, (-657455652752977 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg2Trace.Q3.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
