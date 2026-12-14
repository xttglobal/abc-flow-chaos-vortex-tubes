/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState19
import ABCFlow.Leg2Data.Q3TangentState18
import ABCFlow.Leg2Trace.Q3Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(1792972924957 : ℚ) / 1152921504606846976, (2048207414285 : ℚ) / 1152921504606846976⟩, ⟨(-372451866319 : ℚ) / 1152921504606846976, (-311174835299 : ℚ) / 1152921504606846976⟩, ⟨(2067807869875 : ℚ) / 1152921504606846976, (2260486036477 : ℚ) / 1152921504606846976⟩], ![⟨(-98001188445917 : ℚ) / 1152921504606846976, (-10450017370489 : ℚ) / 144115188075855872⟩, ⟨(-60782400259615 : ℚ) / 144115188075855872, (-458617009007279 : ℚ) / 1152921504606846976⟩, ⟨(-452585371042711 : ℚ) / 1152921504606846976, (-425251119553349 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg2Trace.Q3.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
