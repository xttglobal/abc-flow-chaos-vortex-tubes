/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState126
import ABCFlow.Leg4Data.Q3TangentState125
import ABCFlow.Leg4Trace.Q3Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(392200429038257 : ℚ) / 1152921504606846976, (465149328613285 : ℚ) / 1152921504606846976⟩, ⟨(251720058528399 : ℚ) / 1152921504606846976, (40944678037299 : ℚ) / 144115188075855872⟩, ⟨(-554152580798325 : ℚ) / 1152921504606846976, (-240979368123271 : ℚ) / 576460752303423488⟩], ![⟨(803344616988857 : ℚ) / 576460752303423488, (483975913912417 : ℚ) / 288230376151711744⟩, ⟨(1115219970834765 : ℚ) / 1152921504606846976, (1450068788169781 : ℚ) / 1152921504606846976⟩, ⟨(-2293320054402901 : ℚ) / 1152921504606846976, (-487317553794361 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg4Trace.Q3.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
