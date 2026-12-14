/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState106
import ABCFlow.Leg7Data.Q2TangentState105
import ABCFlow.Leg7Trace.Q2Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-4380687404437 : ℚ) / 36028797018963968, (-105298305218817 : ℚ) / 1152921504606846976⟩, ⟨(-404673189380657 : ℚ) / 576460752303423488, (-700758901794691 : ℚ) / 1152921504606846976⟩, ⟨(-878225104664661 : ℚ) / 1152921504606846976, (-765584936647327 : ℚ) / 1152921504606846976⟩], ![⟨(-373842370974847 : ℚ) / 1152921504606846976, (-240095594640923 : ℚ) / 1152921504606846976⟩, ⟨(-45409813770543 : ℚ) / 18014398509481984, (-312899447258097 : ℚ) / 144115188075855872⟩, ⟨(-761143397318983 : ℚ) / 288230376151711744, (-82335209476073 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg7Trace.Q2.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
