/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState35
import ABCFlow.Leg7Data.Q3TangentState34
import ABCFlow.Leg7Trace.Q3Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(15180842628487 : ℚ) / 1152921504606846976, (17494832146779 : ℚ) / 1152921504606846976⟩, ⟨(-1847169816731 : ℚ) / 288230376151711744, (-2994917997763 : ℚ) / 576460752303423488⟩, ⟨(11086216987597 : ℚ) / 1152921504606846976, (3135005108565 : ℚ) / 288230376151711744⟩], ![⟨(51303477188049 : ℚ) / 1152921504606846976, (32397675462271 : ℚ) / 576460752303423488⟩, ⟨(-433097059301017 : ℚ) / 576460752303423488, (-854551437477023 : ℚ) / 1152921504606846976⟩, ⟨(-189575825697803 : ℚ) / 288230376151711744, (-751286589710963 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg7Trace.Q3.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
