/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState129
import ABCFlow.Leg4Data.Q0TangentState128
import ABCFlow.Leg4Trace.Q0Step128

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step128 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step128
  inputBox := box128
  outputBox := box129
  tubeBox := ![![⟨(302910758638351 : ℚ) / 576460752303423488, (638962149242447 : ℚ) / 1152921504606846976⟩, ⟨(469148111521747 : ℚ) / 1152921504606846976, (124915502330061 : ℚ) / 288230376151711744⟩, ⟨(-360586322013645 : ℚ) / 576460752303423488, (-687658222747177 : ℚ) / 1152921504606846976⟩], ![⟨(1224953596679731 : ℚ) / 576460752303423488, (2625570424384829 : ℚ) / 1152921504606846976⟩, ⟨(1982560383202941 : ℚ) / 1152921504606846976, (2140191080314079 : ℚ) / 1152921504606846976⟩, ⟨(-1487653431205087 : ℚ) / 576460752303423488, (-1395573323250909 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step128_accepted : step128.check = true := by
  apply step128.check_of_parts ABCFlow.Leg4Trace.Q0.step128_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
