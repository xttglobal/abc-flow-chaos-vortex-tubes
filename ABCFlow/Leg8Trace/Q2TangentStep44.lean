/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState45
import ABCFlow.Leg8Data.Q2TangentState44
import ABCFlow.Leg8Trace.Q2Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(37214046135331 : ℚ) / 576460752303423488, (43563265280437 : ℚ) / 576460752303423488⟩, ⟨(-7233752660435 : ℚ) / 144115188075855872, (-3001353039295 : ℚ) / 72057594037927936⟩, ⟨(25653182732905 : ℚ) / 576460752303423488, (30229502987129 : ℚ) / 576460752303423488⟩], ![⟨(178007714889163 : ℚ) / 576460752303423488, (103125326727 : ℚ) / 281474976710656⟩, ⟨(-111757483418997 : ℚ) / 144115188075855872, (-432164179382243 : ℚ) / 576460752303423488⟩, ⟨(-319244257576999 : ℚ) / 1152921504606846976, (-241351542851207 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg8Trace.Q2.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
