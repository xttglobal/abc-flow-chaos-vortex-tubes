/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState91
import ABCFlow.Leg4Data.Q1TangentState90
import ABCFlow.Leg4Trace.Q1Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-14945543135 : ℚ) / 562949953421312, (-1220660632155 : ℚ) / 576460752303423488⟩, ⟨(-163093422058041 : ℚ) / 288230376151711744, (-71483072597883 : ℚ) / 144115188075855872⟩, ⟨(-695954246446167 : ℚ) / 1152921504606846976, (-77441797326411 : ℚ) / 144115188075855872⟩], ![⟨(-81615898854849 : ℚ) / 576460752303423488, (-70423701527825 : ℚ) / 1152921504606846976⟩, ⟨(-1153008802189831 : ℚ) / 576460752303423488, (-1010832476002007 : ℚ) / 576460752303423488⟩, ⟨(-2280964062091761 : ℚ) / 1152921504606846976, (-1998096425864693 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg4Trace.Q1.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
