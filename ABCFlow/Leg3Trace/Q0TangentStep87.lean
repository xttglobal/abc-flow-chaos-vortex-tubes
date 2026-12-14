/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState88
import ABCFlow.Leg3Data.Q0TangentState87
import ABCFlow.Leg3Trace.Q0Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(4437404260771 : ℚ) / 1152921504606846976, (13329082302629 : ℚ) / 576460752303423488⟩, ⟨(-480716788449185 : ℚ) / 1152921504606846976, (-421310769016529 : ℚ) / 1152921504606846976⟩, ⟨(-262215153711837 : ℚ) / 576460752303423488, (-58363880705829 : ℚ) / 144115188075855872⟩], ![⟨(-14000649808055 : ℚ) / 288230376151711744, (3994503845239 : ℚ) / 144115188075855872⟩, ⟨(-1006600017607257 : ℚ) / 576460752303423488, (-1773092239391907 : ℚ) / 1152921504606846976⟩, ⟨(-493669240850341 : ℚ) / 288230376151711744, (-1726815363008573 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg3Trace.Q0.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
