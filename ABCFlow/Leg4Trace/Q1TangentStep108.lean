/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState109
import ABCFlow.Leg4Data.Q1TangentState108
import ABCFlow.Leg4Trace.Q1Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-3797211470463 : ℚ) / 72057594037927936, (-16939714944203 : ℚ) / 576460752303423488⟩, ⟨(-275223308394275 : ℚ) / 576460752303423488, (-235773632787041 : ℚ) / 576460752303423488⟩, ⟨(-152000874932543 : ℚ) / 288230376151711744, (-527352459006349 : ℚ) / 1152921504606846976⟩], ![⟨(-112088571255507 : ℚ) / 1152921504606846976, (-7633034469029 : ℚ) / 576460752303423488⟩, ⟨(-1916689906173241 : ℚ) / 1152921504606846976, (-1629383808398653 : ℚ) / 1152921504606846976⟩, ⟨(-2058173175194003 : ℚ) / 1152921504606846976, (-221669648232053 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg4Trace.Q1.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
