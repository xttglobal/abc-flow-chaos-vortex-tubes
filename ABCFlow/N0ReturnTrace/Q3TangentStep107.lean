/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState108
import ABCFlow.N0ReturnData.Q3TangentState107
import ABCFlow.N0ReturnTrace.Q3Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-22172447650619 : ℚ) / 576460752303423488, (-19112172811617 : ℚ) / 1152921504606846976⟩, ⟨(-120115881082857 : ℚ) / 288230376151711744, (-205389582227019 : ℚ) / 576460752303423488⟩, ⟨(-8371527490897 : ℚ) / 18014398509481984, (-232343038182859 : ℚ) / 576460752303423488⟩], ![⟨(-46773878091027 : ℚ) / 1152921504606846976, (47304692675357 : ℚ) / 1152921504606846976⟩, ⟨(-220044491297923 : ℚ) / 144115188075855872, (-1495452711367547 : ℚ) / 1152921504606846976⟩, ⟨(-951312185845637 : ℚ) / 576460752303423488, (-821951849964319 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.N0ReturnTrace.Q3.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
