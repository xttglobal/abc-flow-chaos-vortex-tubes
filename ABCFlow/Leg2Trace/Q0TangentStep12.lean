/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState13
import ABCFlow.Leg2Data.Q0TangentState12
import ABCFlow.Leg2Trace.Q0Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(548212538431 : ℚ) / 1152921504606846976, (370124848205 : ℚ) / 576460752303423488⟩, ⟨(-994152601071 : ℚ) / 1152921504606846976, (-209640578357 : ℚ) / 288230376151711744⟩, ⟨(1364565407871 : ℚ) / 1152921504606846976, (358439366643 : ℚ) / 288230376151711744⟩], ![⟨(-105443441263943 : ℚ) / 576460752303423488, (-185811306818887 : ℚ) / 1152921504606846976⟩, ⟨(-162332604708157 : ℚ) / 576460752303423488, (-148552944275883 : ℚ) / 576460752303423488⟩, ⟨(-72005706063367 : ℚ) / 288230376151711744, (-129737965467321 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg2Trace.Q0.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
