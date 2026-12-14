/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState105
import ABCFlow.Leg4Data.Q1TangentState104
import ABCFlow.Leg4Trace.Q1Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-10530683301077 : ℚ) / 72057594037927936, (-138278314094799 : ℚ) / 1152921504606846976⟩, ⟨(-891862943520807 : ℚ) / 1152921504606846976, (-788606438666075 : ℚ) / 1152921504606846976⟩, ⟨(-956252492471553 : ℚ) / 1152921504606846976, (-106477904585005 : ℚ) / 144115188075855872⟩], ![⟨(-246135197756125 : ℚ) / 576460752303423488, (-94526146880733 : ℚ) / 288230376151711744⟩, ⟨(-773312121407483 : ℚ) / 288230376151711744, (-679506122615037 : ℚ) / 288230376151711744⟩, ⟨(-1613353107260631 : ℚ) / 576460752303423488, (-2852201041935475 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg4Trace.Q1.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
