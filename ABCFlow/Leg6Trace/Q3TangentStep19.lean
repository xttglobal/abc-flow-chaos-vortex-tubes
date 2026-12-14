/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState20
import ABCFlow.Leg6Data.Q3TangentState19
import ABCFlow.Leg6Trace.Q3Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(-17751788722477 : ℚ) / 1152921504606846976, (-8644598234665 : ℚ) / 576460752303423488⟩, ⟨(-25121081829435 : ℚ) / 1152921504606846976, (-23545506289629 : ℚ) / 1152921504606846976⟩, ⟨(-1896114504607 : ℚ) / 576460752303423488, (-1308370649565 : ℚ) / 576460752303423488⟩], ![⟨(-93348994523571 : ℚ) / 576460752303423488, (-166772993166669 : ℚ) / 1152921504606846976⟩, ⟨(22680509291241 : ℚ) / 72057594037927936, (25927967019217 : ℚ) / 72057594037927936⟩, ⟨(489937549071475 : ℚ) / 1152921504606846976, (556712432636171 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg6Trace.Q3.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
