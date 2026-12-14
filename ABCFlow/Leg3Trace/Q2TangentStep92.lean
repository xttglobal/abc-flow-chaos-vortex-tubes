/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState93
import ABCFlow.Leg3Data.Q2TangentState92
import ABCFlow.Leg3Trace.Q2Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-137289338525955 : ℚ) / 1152921504606846976, (-13191025648651 : ℚ) / 144115188075855872⟩, ⟨(-217608742803121 : ℚ) / 288230376151711744, (-391655652712089 : ℚ) / 576460752303423488⟩, ⟨(-899219386113261 : ℚ) / 1152921504606846976, (-814250125678921 : ℚ) / 1152921504606846976⟩], ![⟨(-583547037335437 : ℚ) / 1152921504606846976, (-58055805973285 : ℚ) / 144115188075855872⟩, ⟨(-893302152511459 : ℚ) / 288230376151711744, (-1604144704031025 : ℚ) / 576460752303423488⟩, ⟨(-882447933456159 : ℚ) / 288230376151711744, (-3163547445897627 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg3Trace.Q2.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
