/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState123
import ABCFlow.Leg4Data.Q0TangentState122
import ABCFlow.Leg4Trace.Q0Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(247260419847777 : ℚ) / 1152921504606846976, (36839618072833 : ℚ) / 144115188075855872⟩, ⟨(42325670626135 : ℚ) / 576460752303423488, (35232022678601 : ℚ) / 288230376151711744⟩, ⟨(-394208613361389 : ℚ) / 1152921504606846976, (-351602942988887 : ℚ) / 1152921504606846976⟩], ![⟨(503833937170797 : ℚ) / 576460752303423488, (1216819461665029 : ℚ) / 1152921504606846976⟩, ⟨(216196526610619 : ℚ) / 576460752303423488, (670262037331727 : ℚ) / 1152921504606846976⟩, ⟨(-1574249156058705 : ℚ) / 1152921504606846976, (-682401173704309 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg4Trace.Q0.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
