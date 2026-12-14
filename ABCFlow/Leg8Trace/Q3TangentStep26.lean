/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState27
import ABCFlow.Leg8Data.Q3TangentState26
import ABCFlow.Leg8Trace.Q3Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(5633999274319 : ℚ) / 1152921504606846976, (400465949383 : ℚ) / 72057594037927936⟩, ⟨(-654119742045 : ℚ) / 576460752303423488, (-1006165508833 : ℚ) / 1152921504606846976⟩, ⟨(5028943650993 : ℚ) / 1152921504606846976, (2781269702935 : ℚ) / 576460752303423488⟩], ![⟨(-1201886984977 : ℚ) / 72057594037927936, (-11359183850195 : ℚ) / 1152921504606846976⟩, ⟨(-348406816242609 : ℚ) / 576460752303423488, (-336156989041665 : ℚ) / 576460752303423488⟩, ⟨(-648189419765867 : ℚ) / 1152921504606846976, (-313310727144009 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg8Trace.Q3.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
