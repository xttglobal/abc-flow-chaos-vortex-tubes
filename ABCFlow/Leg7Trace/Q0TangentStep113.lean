/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState114
import ABCFlow.Leg7Data.Q0TangentState113
import ABCFlow.Leg7Trace.Q0Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(55831107322551 : ℚ) / 1152921504606846976, (76490101356225 : ℚ) / 1152921504606846976⟩, ⟨(-136517499667905 : ℚ) / 576460752303423488, (-224107224870095 : ℚ) / 1152921504606846976⟩, ⟨(-183947798127525 : ℚ) / 576460752303423488, (-83205131094011 : ℚ) / 288230376151711744⟩], ![⟨(321738294832661 : ℚ) / 1152921504606846976, (400345506955279 : ℚ) / 1152921504606846976⟩, ⟨(-479066826544355 : ℚ) / 576460752303423488, (-382681697867081 : ℚ) / 576460752303423488⟩, ⟨(-655830679576957 : ℚ) / 576460752303423488, (-594834932329781 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg7Trace.Q0.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
