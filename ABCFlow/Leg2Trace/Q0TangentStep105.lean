/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState106
import ABCFlow.Leg2Data.Q0TangentState105
import ABCFlow.Leg2Trace.Q0Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-43535410663179 : ℚ) / 576460752303423488, (-60018965948701 : ℚ) / 1152921504606846976⟩, ⟨(-576435003164493 : ℚ) / 1152921504606846976, (-248265674587145 : ℚ) / 576460752303423488⟩, ⟨(-630930964329447 : ℚ) / 1152921504606846976, (-273846207425759 : ℚ) / 576460752303423488⟩], ![⟨(-221700399522261 : ℚ) / 1152921504606846976, (-112657013704329 : ℚ) / 1152921504606846976⟩, ⟨(-1117318547870347 : ℚ) / 576460752303423488, (-957955883609061 : ℚ) / 576460752303423488⟩, ⟨(-2363950637978017 : ℚ) / 1152921504606846976, (-1020481304517447 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg2Trace.Q0.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
