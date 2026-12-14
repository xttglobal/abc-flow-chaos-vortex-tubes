/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState77
import ABCFlow.Leg6Data.Q2TangentState76
import ABCFlow.Leg6Trace.Q2Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(-11027156115067 : ℚ) / 288230376151711744, (-18462233947815 : ℚ) / 576460752303423488⟩, ⟨(-74382976977463 : ℚ) / 1152921504606846976, (-17143892934001 : ℚ) / 288230376151711744⟩, ⟨(-5394232877805 : ℚ) / 1152921504606846976, (1059026923933 : ℚ) / 288230376151711744⟩], ![⟨(-353311577647309 : ℚ) / 1152921504606846976, (-284978439586185 : ℚ) / 1152921504606846976⟩, ⟨(-899662406105811 : ℚ) / 1152921504606846976, (-855343604450101 : ℚ) / 1152921504606846976⟩, ⟨(-100412627993167 : ℚ) / 576460752303423488, (-94005786143675 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg6Trace.Q2.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
