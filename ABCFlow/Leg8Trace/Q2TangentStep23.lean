/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState24
import ABCFlow.Leg8Data.Q2TangentState23
import ABCFlow.Leg8Trace.Q2Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(1932498050443 : ℚ) / 576460752303423488, (4379153927367 : ℚ) / 1152921504606846976⟩, ⟨(-603055092335 : ℚ) / 1152921504606846976, (-480677514427 : ℚ) / 1152921504606846976⟩, ⟨(3749412995555 : ℚ) / 1152921504606846976, (4131398423921 : ℚ) / 1152921504606846976⟩], ![⟨(-2732582185817 : ℚ) / 72057594037927936, (-8673761011367 : ℚ) / 288230376151711744⟩, ⟨(-312056369872053 : ℚ) / 576460752303423488, (-149192893220917 : ℚ) / 288230376151711744⟩, ⟨(-292121840913719 : ℚ) / 576460752303423488, (-279288785291633 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg8Trace.Q2.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
