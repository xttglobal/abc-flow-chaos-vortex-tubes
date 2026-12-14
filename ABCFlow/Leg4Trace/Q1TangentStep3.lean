/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState4
import ABCFlow.Leg4Data.Q1TangentState3
import ABCFlow.Leg4Trace.Q1Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-611931609053 : ℚ) / 1152921504606846976, (-17777180671 : ℚ) / 36028797018963968⟩, ⟨(-827553090263 : ℚ) / 576460752303423488, (-798390752957 : ℚ) / 576460752303423488⟩, ⟨(265451209505 : ℚ) / 576460752303423488, (351406693915 : ℚ) / 576460752303423488⟩], ![⟨(-47146611645905 : ℚ) / 144115188075855872, (-93274984903615 : ℚ) / 288230376151711744⟩, ⟨(-1154350649897 : ℚ) / 144115188075855872, (39372464380205 : ℚ) / 1152921504606846976⟩, ⟨(-6976615314491 : ℚ) / 144115188075855872, (-39622955832923 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg4Trace.Q1.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
