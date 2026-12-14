/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState122
import ABCFlow.Leg7Data.Q3TangentState121
import ABCFlow.Leg7Trace.Q3Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(246983204854277 : ℚ) / 1152921504606846976, (148072581189677 : ℚ) / 576460752303423488⟩, ⟨(30414933932357 : ℚ) / 576460752303423488, (59898877991493 : ℚ) / 576460752303423488⟩, ⟨(-201497591784561 : ℚ) / 576460752303423488, (-360050778299667 : ℚ) / 1152921504606846976⟩], ![⟨(1074316126823069 : ℚ) / 1152921504606846976, (1301489461222881 : ℚ) / 1152921504606846976⟩, ⟨(373564409564963 : ℚ) / 1152921504606846976, (317569082272067 : ℚ) / 576460752303423488⟩, ⟨(-844040278282023 : ℚ) / 576460752303423488, (-731991349627963 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg7Trace.Q3.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
