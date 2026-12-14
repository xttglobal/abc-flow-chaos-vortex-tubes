/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState3
import ABCFlow.Leg6Trace.Q2TangentStep1
import ABCFlow.Leg6Trace.Q2Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-1558827194597 : ℚ) / 144115188075855872, (-12345883759349 : ℚ) / 1152921504606846976⟩, ⟨(-4132659304769 : ℚ) / 1152921504606846976, (-675405676805 : ℚ) / 288230376151711744⟩, ⟨(288359689093 : ℚ) / 576460752303423488, (867589024829 : ℚ) / 1152921504606846976⟩], ![⟨(-2608339577237 : ℚ) / 576460752303423488, (-608593401973 : ℚ) / 288230376151711744⟩, ⟨(3257418315521 : ℚ) / 36028797018963968, (52513272859385 : ℚ) / 576460752303423488⟩, ⟨(811955984915 : ℚ) / 36028797018963968, (39215297858775 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg6Trace.Q2.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
