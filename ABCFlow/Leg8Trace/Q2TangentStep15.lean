/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState16
import ABCFlow.Leg8Data.Q2TangentState15
import ABCFlow.Leg8Trace.Q2Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(646978570721 : ℚ) / 576460752303423488, (765100416491 : ℚ) / 576460752303423488⟩, ⟨(-698972604581 : ℚ) / 1152921504606846976, (-283719998339 : ℚ) / 576460752303423488⟩, ⟨(1853108503871 : ℚ) / 1152921504606846976, (998555049005 : ℚ) / 576460752303423488⟩], ![⟨(-146218387984827 : ℚ) / 1152921504606846976, (-63274922907311 : ℚ) / 576460752303423488⟩, ⟨(-3161353065647 : ℚ) / 9007199254740992, (-94418593838761 : ℚ) / 288230376151711744⟩, ⟨(-186022375104969 : ℚ) / 576460752303423488, (-344315060575719 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg8Trace.Q2.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
