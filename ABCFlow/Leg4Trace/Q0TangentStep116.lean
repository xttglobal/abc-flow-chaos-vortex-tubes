/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState117
import ABCFlow.Leg4Data.Q0TangentState116
import ABCFlow.Leg4Trace.Q0Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(92767017485285 : ℚ) / 1152921504606846976, (57085591255575 : ℚ) / 576460752303423488⟩, ⟨(-9776291487581 : ℚ) / 72057594037927936, (-57857843176395 : ℚ) / 576460752303423488⟩, ⟨(-74911049023661 : ℚ) / 288230376151711744, (-17744465268025 : ℚ) / 72057594037927936⟩], ![⟨(415791820910377 : ℚ) / 1152921504606846976, (503691854271165 : ℚ) / 1152921504606846976⟩, ⟨(-31623941831411 : ℚ) / 72057594037927936, (-344120972636567 : ℚ) / 1152921504606846976⟩, ⟨(-1075731283052071 : ℚ) / 1152921504606846976, (-1023070339161163 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg4Trace.Q0.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
