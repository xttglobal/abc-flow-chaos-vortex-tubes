/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState29
import ABCFlow.Leg6Data.Q2TangentState28
import ABCFlow.Leg6Trace.Q2Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(-2146906734125 : ℚ) / 1152921504606846976, (450528252103 : ℚ) / 576460752303423488⟩, ⟨(-42324896832449 : ℚ) / 1152921504606846976, (-20269887739483 : ℚ) / 576460752303423488⟩, ⟨(-154427313863 : ℚ) / 9007199254740992, (-18123036856993 : ℚ) / 1152921504606846976⟩], ![⟨(-306967339348359 : ℚ) / 1152921504606846976, (-296285579795621 : ℚ) / 1152921504606846976⟩, ⟨(1046293394809621 : ℚ) / 1152921504606846976, (1125103539866329 : ℚ) / 1152921504606846976⟩, ⟨(1268103672522793 : ℚ) / 1152921504606846976, (1349594022634407 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg6Trace.Q2.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
