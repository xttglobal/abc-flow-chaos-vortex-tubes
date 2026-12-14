/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState56
import ABCFlow.N0ReturnData.Q0TangentState55
import ABCFlow.N0ReturnTrace.Q0Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(387373594132173 : ℚ) / 1152921504606846976, (443982609761493 : ℚ) / 1152921504606846976⟩, ⟨(-188558362558123 : ℚ) / 576460752303423488, (-161540569593789 : ℚ) / 576460752303423488⟩, ⟨(293970097630983 : ℚ) / 1152921504606846976, (339173599428135 : ℚ) / 1152921504606846976⟩], ![⟨(1052422826346309 : ℚ) / 576460752303423488, (1212175922798953 : ℚ) / 576460752303423488⟩, ⟨(-2502690383666937 : ℚ) / 1152921504606846976, (-1102288133115891 : ℚ) / 576460752303423488⟩, ⟨(727832179001091 : ℚ) / 576460752303423488, (1756625940327737 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.N0ReturnTrace.Q0.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
