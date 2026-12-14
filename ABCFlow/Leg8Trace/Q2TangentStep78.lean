/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState79
import ABCFlow.Leg8Data.Q2TangentState78
import ABCFlow.Leg8Trace.Q2Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(39690046925919 : ℚ) / 288230376151711744, (21792018179933 : ℚ) / 144115188075855872⟩, ⟨(-58872282304829 : ℚ) / 288230376151711744, (-113931714808833 : ℚ) / 576460752303423488⟩, ⟨(-209383428533129 : ℚ) / 1152921504606846976, (-43425011004343 : ℚ) / 288230376151711744⟩], ![⟨(532564865551305 : ℚ) / 1152921504606846976, (310281226523531 : ℚ) / 576460752303423488⟩, ⟨(-1041786729152573 : ℚ) / 1152921504606846976, (-1002119941901619 : ℚ) / 1152921504606846976⟩, ⟨(-235070404556499 : ℚ) / 576460752303423488, (-318331321692663 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg8Trace.Q2.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
