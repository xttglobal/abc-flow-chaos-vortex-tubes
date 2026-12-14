/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState46
import ABCFlow.Leg8Data.Q3TangentState45
import ABCFlow.Leg8Trace.Q3Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(43516398275275 : ℚ) / 576460752303423488, (101957210188113 : ℚ) / 1152921504606846976⟩, ⟨(-4348398005801 : ℚ) / 72057594037927936, (-57784035971075 : ℚ) / 1152921504606846976⟩, ⟨(60380593107765 : ℚ) / 1152921504606846976, (1113917988023 : ℚ) / 18014398509481984⟩], ![⟨(422095966698537 : ℚ) / 1152921504606846976, (500399766605981 : ℚ) / 1152921504606846976⟩, ⟨(-933982811385853 : ℚ) / 1152921504606846976, (-893802490589087 : ℚ) / 1152921504606846976⟩, ⟨(-241729820447193 : ℚ) / 1152921504606846976, (-153039051580205 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.Leg8Trace.Q3.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
