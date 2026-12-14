/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState98
import ABCFlow.Leg4Data.Q1TangentState97
import ABCFlow.Leg4Trace.Q1Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-119143747373909 : ℚ) / 576460752303423488, (-105696254408701 : ℚ) / 576460752303423488⟩, ⟨(-1235628975386619 : ℚ) / 1152921504606846976, (-580919179481335 : ℚ) / 576460752303423488⟩, ⟨(-1274854689562373 : ℚ) / 1152921504606846976, (-598811933226093 : ℚ) / 576460752303423488⟩], ![⟨(-398034649303861 : ℚ) / 576460752303423488, (-355994112234841 : ℚ) / 576460752303423488⟩, ⟨(-4274502870552221 : ℚ) / 1152921504606846976, (-3996303843412117 : ℚ) / 1152921504606846976⟩, ⟨(-4291184119475497 : ℚ) / 1152921504606846976, (-3993787895161777 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg4Trace.Q1.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
