/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState48
import ABCFlow.Leg8Data.Q3TangentState47
import ABCFlow.Leg8Trace.Q3Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(119365270122673 : ℚ) / 1152921504606846976, (139959364841391 : ℚ) / 1152921504606846976⟩, ⟨(-6277989041961 : ℚ) / 72057594037927936, (-83569499558539 : ℚ) / 1152921504606846976⟩, ⟨(42086945889161 : ℚ) / 576460752303423488, (49813991250273 : ℚ) / 576460752303423488⟩], ![⟨(589453195616187 : ℚ) / 1152921504606846976, (348922772370943 : ℚ) / 576460752303423488⟩, ⟨(-526014325875359 : ℚ) / 576460752303423488, (-61476161473321 : ℚ) / 72057594037927936⟩, ⟨(-52802716804513 : ℚ) / 1152921504606846976, (7842756129945 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg8Trace.Q3.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
