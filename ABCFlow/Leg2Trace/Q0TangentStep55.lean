/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState56
import ABCFlow.Leg2Data.Q0TangentState55
import ABCFlow.Leg2Trace.Q0Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(360597600933257 : ℚ) / 1152921504606846976, (413311520707711 : ℚ) / 1152921504606846976⟩, ⟨(-175535429901159 : ℚ) / 576460752303423488, (-150377908113061 : ℚ) / 576460752303423488⟩, ⟨(273700877395935 : ℚ) / 1152921504606846976, (315801796310473 : ℚ) / 1152921504606846976⟩], ![⟨(2101448234274357 : ℚ) / 1152921504606846976, (1210278710111015 : ℚ) / 576460752303423488⟩, ⟨(-1249496597785537 : ℚ) / 576460752303423488, (-1100648485418457 : ℚ) / 576460752303423488⟩, ⟨(1453355340712815 : ℚ) / 1152921504606846976, (109624137126735 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg2Trace.Q0.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
