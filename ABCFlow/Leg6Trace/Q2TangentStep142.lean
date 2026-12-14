/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState143
import ABCFlow.Leg6Data.Q2TangentState142
import ABCFlow.Leg6Trace.Q2Step142

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step142 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step142
  inputBox := box142
  outputBox := box143
  tubeBox := ![![⟨(-99188045478463 : ℚ) / 576460752303423488, (-44205099815815 : ℚ) / 288230376151711744⟩, ⟨(101721795602417 : ℚ) / 288230376151711744, (225390041581543 : ℚ) / 576460752303423488⟩, ⟨(456734712164519 : ℚ) / 1152921504606846976, (259574831501867 : ℚ) / 576460752303423488⟩], ![⟨(293302967421771 : ℚ) / 1152921504606846976, (190238636645271 : ℚ) / 576460752303423488⟩, ⟨(-1371955603425157 : ℚ) / 1152921504606846976, (-1273768427589303 : ℚ) / 1152921504606846976⟩, ⟨(-967235349479985 : ℚ) / 1152921504606846976, (-774044086869841 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step142_accepted : step142.check = true := by
  apply step142.check_of_parts ABCFlow.Leg6Trace.Q2.step142_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
