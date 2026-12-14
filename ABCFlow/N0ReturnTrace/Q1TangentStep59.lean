/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState60
import ABCFlow.N0ReturnData.Q1TangentState59
import ABCFlow.N0ReturnTrace.Q1Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(606036384293039 : ℚ) / 1152921504606846976, (661430939293865 : ℚ) / 1152921504606846976⟩, ⟨(-599126118383553 : ℚ) / 1152921504606846976, (-270816595203007 : ℚ) / 576460752303423488⟩, ⟨(233659391047549 : ℚ) / 576460752303423488, (511209712865213 : ℚ) / 1152921504606846976⟩], ![⟨(3322725776089477 : ℚ) / 1152921504606846976, (227345423193799 : ℚ) / 72057594037927936⟩, ⟨(-931218015013829 : ℚ) / 288230376151711744, (-425269201197825 : ℚ) / 144115188075855872⟩, ⟨(2619824364347397 : ℚ) / 1152921504606846976, (2921089474316525 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.N0ReturnTrace.Q1.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
