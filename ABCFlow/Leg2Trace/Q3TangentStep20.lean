/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState21
import ABCFlow.Leg2Data.Q3TangentState20
import ABCFlow.Leg2Trace.Q3Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(1164363024071 : ℚ) / 576460752303423488, (660428867591 : ℚ) / 288230376151711744⟩, ⟨(-19878408537 : ℚ) / 72057594037927936, (-299910855561 : ℚ) / 1152921504606846976⟩, ⟨(1238236677933 : ℚ) / 576460752303423488, (339889288303 : ℚ) / 144115188075855872⟩], ![⟨(-73235539967313 : ℚ) / 1152921504606846976, (-61525960031425 : ℚ) / 1152921504606846976⟩, ⟨(-270736355924165 : ℚ) / 576460752303423488, (-513680661069989 : ℚ) / 1152921504606846976⟩, ⟨(-126524624398731 : ℚ) / 288230376151711744, (-479054159996987 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg2Trace.Q3.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
