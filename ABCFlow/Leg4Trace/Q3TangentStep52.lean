/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState53
import ABCFlow.Leg4Data.Q3TangentState52
import ABCFlow.Leg4Trace.Q3Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(204700321558567 : ℚ) / 1152921504606846976, (119789969649967 : ℚ) / 576460752303423488⟩, ⟨(-186517794427 : ℚ) / 1125899906842624, (-159974615272473 : ℚ) / 1152921504606846976⟩, ⟨(76478180233811 : ℚ) / 576460752303423488, (180803753186429 : ℚ) / 1152921504606846976⟩], ![⟨(1090420543177273 : ℚ) / 1152921504606846976, (642789202807479 : ℚ) / 576460752303423488⟩, ⟨(-1473312817802777 : ℚ) / 1152921504606846976, (-656948208723999 : ℚ) / 576460752303423488⟩, ⟨(261201748182419 : ℚ) / 576460752303423488, (715189038521303 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.Leg4Trace.Q3.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
