/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState45
import ABCFlow.Leg3Data.Q2TangentState44
import ABCFlow.Leg3Trace.Q2Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(61000513535495 : ℚ) / 1152921504606846976, (71416009453581 : ℚ) / 1152921504606846976⟩, ⟨(-23771166327837 : ℚ) / 576460752303423488, (-39451916483663 : ℚ) / 1152921504606846976⟩, ⟨(42118512743601 : ℚ) / 1152921504606846976, (24821484317331 : ℚ) / 576460752303423488⟩], ![⟨(175493740404763 : ℚ) / 576460752303423488, (416483627323973 : ℚ) / 1152921504606846976⟩, ⟨(-441188645775893 : ℚ) / 576460752303423488, (-853184511570417 : ℚ) / 1152921504606846976⟩, ⟨(-19643332381953 : ℚ) / 72057594037927936, (-118578454289451 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg3Trace.Q2.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
