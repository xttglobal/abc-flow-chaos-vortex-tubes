/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState123
import ABCFlow.N0ReturnData.Q2TangentState122
import ABCFlow.N0ReturnTrace.Q2Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(305814766157373 : ℚ) / 1152921504606846976, (181807442449377 : ℚ) / 576460752303423488⟩, ⟨(5013137005657 : ℚ) / 36028797018963968, (223855782051277 : ℚ) / 1152921504606846976⟩, ⟨(-14038117595899 : ℚ) / 36028797018963968, (-393260275258159 : ℚ) / 1152921504606846976⟩], ![⟨(1342525061031577 : ℚ) / 1152921504606846976, (1612362844984603 : ℚ) / 1152921504606846976⟩, ⟨(402303314627719 : ℚ) / 576460752303423488, (136773543518745 : ℚ) / 144115188075855872⟩, ⟨(-979529820081749 : ℚ) / 576460752303423488, (-209712983477845 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.N0ReturnTrace.Q2.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
