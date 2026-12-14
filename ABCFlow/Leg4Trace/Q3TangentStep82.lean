/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState83
import ABCFlow.Leg4Data.Q3TangentState82
import ABCFlow.Leg4Trace.Q3Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(14252449521957 : ℚ) / 144115188075855872, (125164818915665 : ℚ) / 1152921504606846976⟩, ⟨(-251556257045807 : ℚ) / 1152921504606846976, (-115873559833083 : ℚ) / 576460752303423488⟩, ⟨(-136863550484571 : ℚ) / 576460752303423488, (-14953768258779 : ℚ) / 72057594037927936⟩], ![⟨(359444871651747 : ℚ) / 1152921504606846976, (209964644593263 : ℚ) / 576460752303423488⟩, ⟨(-511862707275521 : ℚ) / 576460752303423488, (-60531189787851 : ℚ) / 72057594037927936⟩, ⟨(-388305912969821 : ℚ) / 576460752303423488, (-318153447071127 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg4Trace.Q3.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
