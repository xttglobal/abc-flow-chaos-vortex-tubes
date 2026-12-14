/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState35
import ABCFlow.Leg2Data.Q2TangentState34
import ABCFlow.Leg2Trace.Q2Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(14562044121453 : ℚ) / 1152921504606846976, (8407868047627 : ℚ) / 576460752303423488⟩, ⟨(-7393451225793 : ℚ) / 1152921504606846976, (-5990274081679 : ℚ) / 1152921504606846976⟩, ⟨(2655946201515 : ℚ) / 288230376151711744, (6026788576305 : ℚ) / 576460752303423488⟩], ![⟨(55343683480357 : ℚ) / 1152921504606846976, (8714619179015 : ℚ) / 144115188075855872⟩, ⟨(-198799455590407 : ℚ) / 288230376151711744, (-787397589179253 : ℚ) / 1152921504606846976⟩, ⟨(-341258199597977 : ℚ) / 576460752303423488, (-670815360546145 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg2Trace.Q2.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
