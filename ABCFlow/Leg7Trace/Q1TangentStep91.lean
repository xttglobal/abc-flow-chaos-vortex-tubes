/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState92
import ABCFlow.Leg7Data.Q1TangentState91
import ABCFlow.Leg7Trace.Q1Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-50815998125711 : ℚ) / 576460752303423488, (-3896344563845 : ℚ) / 72057594037927936⟩, ⟨(-228101083782893 : ℚ) / 288230376151711744, (-402853658719653 : ℚ) / 576460752303423488⟩, ⟨(-954621307260107 : ℚ) / 1152921504606846976, (-426442931313191 : ℚ) / 576460752303423488⟩], ![⟨(-418644275338327 : ℚ) / 1152921504606846976, (-290211264250289 : ℚ) / 1152921504606846976⟩, ⟨(-3283279841605049 : ℚ) / 1152921504606846976, (-361895146491707 : ℚ) / 144115188075855872⟩, ⟨(-3227720740382825 : ℚ) / 1152921504606846976, (-355564633924625 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg7Trace.Q1.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
