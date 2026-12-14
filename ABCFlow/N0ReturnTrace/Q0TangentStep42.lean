/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState43
import ABCFlow.N0ReturnData.Q0TangentState42
import ABCFlow.N0ReturnTrace.Q0Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(3225563778577 : ℚ) / 72057594037927936, (30152592575797 : ℚ) / 576460752303423488⟩, ⟨(-37857761314015 : ℚ) / 1152921504606846976, (-15674756510375 : ℚ) / 576460752303423488⟩, ⟨(35324932568593 : ℚ) / 1152921504606846976, (41418441270369 : ℚ) / 1152921504606846976⟩], ![⟨(63534849966249 : ℚ) / 288230376151711744, (151114593229401 : ℚ) / 576460752303423488⟩, ⟨(-837599688882527 : ℚ) / 1152921504606846976, (-822304877365341 : ℚ) / 1152921504606846976⟩, ⟨(-437039842983965 : ℚ) / 1152921504606846976, (-376847476744005 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.N0ReturnTrace.Q0.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
