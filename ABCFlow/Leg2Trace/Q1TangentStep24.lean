/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState25
import ABCFlow.Leg2Data.Q1TangentState24
import ABCFlow.Leg2Trace.Q1Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(3840496753121 : ℚ) / 1152921504606846976, (2178178849987 : ℚ) / 576460752303423488⟩, ⟨(-681515629285 : ℚ) / 1152921504606846976, (-264157588097 : ℚ) / 576460752303423488⟩, ⟨(3624767227559 : ℚ) / 1152921504606846976, (999653615341 : ℚ) / 288230376151711744⟩], ![⟨(-8834143306591 : ℚ) / 288230376151711744, (-26856407694559 : ℚ) / 1152921504606846976⟩, ⟨(-646575330013317 : ℚ) / 1152921504606846976, (-620301366092567 : ℚ) / 1152921504606846976⟩, ⟨(-301985331942865 : ℚ) / 576460752303423488, (-144920068873003 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg2Trace.Q1.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
