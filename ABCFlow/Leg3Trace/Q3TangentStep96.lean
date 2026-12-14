/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState97
import ABCFlow.Leg3Data.Q3TangentState96
import ABCFlow.Leg3Trace.Q3Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-56031283684595 : ℚ) / 288230376151711744, (-102116654985501 : ℚ) / 576460752303423488⟩, ⟨(-1083442811136245 : ℚ) / 1152921504606846976, (-517914148055269 : ℚ) / 576460752303423488⟩, ⟨(-1124734890843845 : ℚ) / 1152921504606846976, (-1072482554714979 : ℚ) / 1152921504606846976⟩], ![⟨(-873793148589711 : ℚ) / 1152921504606846976, (-804269246807519 : ℚ) / 1152921504606846976⟩, ⟨(-4437603966012691 : ℚ) / 1152921504606846976, (-4223942913992393 : ℚ) / 1152921504606846976⟩, ⟨(-2237209096897873 : ℚ) / 576460752303423488, (-8270248486777 : ℚ) / 2251799813685248⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg3Trace.Q3.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
