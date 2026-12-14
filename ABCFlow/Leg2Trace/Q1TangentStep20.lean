/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState21
import ABCFlow.Leg2Data.Q1TangentState20
import ABCFlow.Leg2Trace.Q1Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(582340965163 : ℚ) / 288230376151711744, (660628461925 : ℚ) / 288230376151711744⟩, ⟨(-317912316975 : ℚ) / 1152921504606846976, (-149916090689 : ℚ) / 576460752303423488⟩, ⟨(1238663371461 : ℚ) / 576460752303423488, (1360035971285 : ℚ) / 576460752303423488⟩], ![⟨(-36657562037901 : ℚ) / 576460752303423488, (-30806071757585 : ℚ) / 576460752303423488⟩, ⟨(-541232811441687 : ℚ) / 1152921504606846976, (-513478661019801 : ℚ) / 1152921504606846976⟩, ⟨(-505863796331495 : ℚ) / 1152921504606846976, (-478843778262563 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg2Trace.Q1.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
