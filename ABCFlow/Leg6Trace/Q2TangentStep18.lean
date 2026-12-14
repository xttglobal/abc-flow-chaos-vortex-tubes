/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState19
import ABCFlow.Leg6Data.Q2TangentState18
import ABCFlow.Leg6Trace.Q2Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(-561619083829 : ℚ) / 36028797018963968, (-8875596354849 : ℚ) / 576460752303423488⟩, ⟨(-23547538427169 : ℚ) / 1152921504606846976, (-2759887803757 : ℚ) / 144115188075855872⟩, ⟨(-2618967647611 : ℚ) / 1152921504606846976, (-1645728182997 : ℚ) / 1152921504606846976⟩], ![⟨(-20856607869647 : ℚ) / 144115188075855872, (-148140755458869 : ℚ) / 1152921504606846976⟩, ⟨(79626585473311 : ℚ) / 288230376151711744, (90724691123771 : ℚ) / 288230376151711744⟩, ⟨(430949326538705 : ℚ) / 1152921504606846976, (489960471182037 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg6Trace.Q2.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
