/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState20
import ABCFlow.Leg2Data.Q3TangentState19
import ABCFlow.Leg2Trace.Q3Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(1023954516217 : ℚ) / 576460752303423488, (1164549908849 : ℚ) / 576460752303423488⟩, ⟨(-333721870839 : ℚ) / 1152921504606846976, (-293030033557 : ℚ) / 1152921504606846976⟩, ⟨(1130037526311 : ℚ) / 576460752303423488, (619233928033 : ℚ) / 288230376151711744⟩], ![⟨(-84989460889155 : ℚ) / 1152921504606846976, (-18006887904047 : ℚ) / 288230376151711744⟩, ⟨(-256942923051627 : ℚ) / 576460752303423488, (-243062300525915 : ℚ) / 576460752303423488⟩, ⟨(-119877896489163 : ℚ) / 288230376151711744, (-226138810206703 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg2Trace.Q3.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
