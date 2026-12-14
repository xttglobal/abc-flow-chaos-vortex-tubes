/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState22
import ABCFlow.Leg3Data.Q0TangentState21
import ABCFlow.Leg3Trace.Q0Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(307493981625 : ℚ) / 144115188075855872, (2787330693943 : ℚ) / 1152921504606846976⟩, ⟨(-326754399263 : ℚ) / 1152921504606846976, (-146030897601 : ℚ) / 576460752303423488⟩, ⟨(2531561109883 : ℚ) / 1152921504606846976, (2783554732627 : ℚ) / 1152921504606846976⟩], ![⟨(-31451469829869 : ℚ) / 576460752303423488, (-52299907527387 : ℚ) / 1152921504606846976⟩, ⟨(-568388034288663 : ℚ) / 1152921504606846976, (-270353004685119 : ℚ) / 576460752303423488⟩, ⟨(-531986267030253 : ℚ) / 1152921504606846976, (-252649608336243 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg3Trace.Q0.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
