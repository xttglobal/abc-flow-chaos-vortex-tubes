/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState46
import ABCFlow.Leg8Data.Q2TangentState45
import ABCFlow.Leg8Trace.Q2Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(87075831556615 : ℚ) / 1152921504606846976, (102008148773637 : ℚ) / 1152921504606846976⟩, ⟨(-69623166671533 : ℚ) / 1152921504606846976, (-57824678877747 : ℚ) / 1152921504606846976⟩, ⟨(60416168208955 : ℚ) / 1152921504606846976, (71333399152251 : ℚ) / 1152921504606846976⟩], ![⟨(210588874758231 : ℚ) / 576460752303423488, (249664485228027 : ℚ) / 576460752303423488⟩, ⟨(-466365029407067 : ℚ) / 576460752303423488, (-892643714868009 : ℚ) / 1152921504606846976⟩, ⟨(-120835184017271 : ℚ) / 576460752303423488, (-153096360777159 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.Leg8Trace.Q2.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
