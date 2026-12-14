/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState99
import ABCFlow.Leg3Data.Q3TangentState98
import ABCFlow.Leg3Trace.Q3Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-13912744076353 : ℚ) / 72057594037927936, (-107487007546873 : ℚ) / 576460752303423488⟩, ⟨(-264289329249977 : ℚ) / 288230376151711744, (-1010582716087339 : ℚ) / 1152921504606846976⟩, ⟨(-1104851421677645 : ℚ) / 1152921504606846976, (-531955592167155 : ℚ) / 576460752303423488⟩], ![⟨(-213093876527965 : ℚ) / 288230376151711744, (-800955025690065 : ℚ) / 1152921504606846976⟩, ⟨(-541278723134795 : ℚ) / 144115188075855872, (-2058813272087803 : ℚ) / 576460752303423488⟩, ⟨(-4398404487520661 : ℚ) / 1152921504606846976, (-2106484127819457 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg3Trace.Q3.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
