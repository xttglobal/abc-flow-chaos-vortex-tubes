/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState46
import ABCFlow.Leg2Data.Q3TangentState45
import ABCFlow.Leg2Trace.Q3Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(38306590242023 : ℚ) / 576460752303423488, (22439196811861 : ℚ) / 288230376151711744⟩, ⟨(-30699594706223 : ℚ) / 576460752303423488, (-25497551939265 : ℚ) / 576460752303423488⟩, ⟨(53221252023151 : ℚ) / 1152921504606846976, (62844654943609 : ℚ) / 1152921504606846976⟩], ![⟨(106047681500757 : ℚ) / 288230376151711744, (251426421285635 : ℚ) / 576460752303423488⟩, ⟨(-116122746981957 : ℚ) / 144115188075855872, (-444104254733153 : ℚ) / 576460752303423488⟩, ⟨(-231619484208209 : ℚ) / 1152921504606846976, (-71356810103905 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.Leg2Trace.Q3.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
