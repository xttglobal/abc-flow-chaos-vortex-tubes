/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState44
import ABCFlow.Leg6Data.Q3TangentState43
import ABCFlow.Leg6Trace.Q3Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(6287717611553 : ℚ) / 576460752303423488, (13783928618651 : ℚ) / 1152921504606846976⟩, ⟨(-11655221581375 : ℚ) / 576460752303423488, (-11392638778237 : ℚ) / 576460752303423488⟩, ⟨(2179256499235 : ℚ) / 288230376151711744, (10498930624589 : ℚ) / 1152921504606846976⟩], ![⟨(170398953225601 : ℚ) / 1152921504606846976, (179568862696643 : ℚ) / 1152921504606846976⟩, ⟨(124973857032821 : ℚ) / 1152921504606846976, (182637099163635 : ℚ) / 1152921504606846976⟩, ⟨(137511985571013 : ℚ) / 288230376151711744, (586368152964355 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg6Trace.Q3.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
