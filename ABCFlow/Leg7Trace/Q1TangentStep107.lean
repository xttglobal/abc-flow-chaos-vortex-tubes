/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState108
import ABCFlow.Leg7Data.Q1TangentState107
import ABCFlow.Leg7Trace.Q1Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-79453512973021 : ℚ) / 1152921504606846976, (-11998831122471 : ℚ) / 288230376151711744⟩, ⟨(-314411431251041 : ℚ) / 576460752303423488, (-538926210300845 : ℚ) / 1152921504606846976⟩, ⟨(-43220339724935 : ℚ) / 72057594037927936, (-598233138324157 : ℚ) / 1152921504606846976⟩], ![⟨(-76461582030751 : ℚ) / 576460752303423488, (-18063554318975 : ℚ) / 576460752303423488⟩, ⟨(-2254189975827787 : ℚ) / 1152921504606846976, (-240003555366391 : ℚ) / 144115188075855872⟩, ⟨(-597694443821197 : ℚ) / 288230376151711744, (-256871190702089 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.Leg7Trace.Q1.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
