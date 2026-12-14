/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState31
import ABCFlow.Leg6Data.Q2TangentState30
import ABCFlow.Leg6Trace.Q2Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(1854456566827 : ℚ) / 576460752303423488, (1675167009453 : ℚ) / 288230376151711744⟩, ⟨(-5331479136909 : ℚ) / 144115188075855872, (-42122160024887 : ℚ) / 1152921504606846976⟩, ⟨(-4892920684631 : ℚ) / 288230376151711744, (-18830495319213 : ℚ) / 1152921504606846976⟩], ![⟨(-275932496099335 : ℚ) / 1152921504606846976, (-3816760680351 : ℚ) / 18014398509481984⟩, ⟨(559349294656671 : ℚ) / 576460752303423488, (571923907903993 : ℚ) / 576460752303423488⟩, ⟨(671698701780999 : ℚ) / 576460752303423488, (1368560032738719 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.Leg6Trace.Q2.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
