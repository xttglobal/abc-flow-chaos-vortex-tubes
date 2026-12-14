/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState123
import ABCFlow.Leg2Data.Q0TangentState122
import ABCFlow.Leg2Trace.Q0Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(142574580939977 : ℚ) / 576460752303423488, (338582848659907 : ℚ) / 1152921504606846976⟩, ⟨(149921322842027 : ℚ) / 1152921504606846976, (208621163278083 : ℚ) / 1152921504606846976⟩, ⟨(-418205859136229 : ℚ) / 1152921504606846976, (-366604697309583 : ℚ) / 1152921504606846976⟩], ![⟨(1333417963768171 : ℚ) / 1152921504606846976, (1598836975543043 : ℚ) / 1152921504606846976⟩, ⟨(801285891158913 : ℚ) / 1152921504606846976, (135805463993949 : ℚ) / 144115188075855872⟩, ⟨(-1942287407990619 : ℚ) / 1152921504606846976, (-1665962132398491 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg2Trace.Q0.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
