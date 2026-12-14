/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState73
import ABCFlow.N0ReturnData.Q1TangentState72
import ABCFlow.N0ReturnTrace.Q1Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(249315227132795 : ℚ) / 1152921504606846976, (17810886254599 : ℚ) / 72057594037927936⟩, ⟨(-281971706187907 : ℚ) / 1152921504606846976, (-249951541006631 : ℚ) / 1152921504606846976⟩, ⟨(4688665055639 : ℚ) / 576460752303423488, (57069124642183 : ℚ) / 1152921504606846976⟩], ![⟨(1129703618343495 : ℚ) / 1152921504606846976, (673142602763163 : ℚ) / 576460752303423488⟩, ⟨(-805413733992125 : ℚ) / 576460752303423488, (-697951863316525 : ℚ) / 576460752303423488⟩, ⟨(15180213155573 : ℚ) / 36028797018963968, (730833356751761 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.N0ReturnTrace.Q1.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
