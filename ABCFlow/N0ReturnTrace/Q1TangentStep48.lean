/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState49
import ABCFlow.N0ReturnData.Q1TangentState48
import ABCFlow.N0ReturnTrace.Q1Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(66224515602341 : ℚ) / 576460752303423488, (155301435375277 : ℚ) / 1152921504606846976⟩, ⟨(-114404671805497 : ℚ) / 1152921504606846976, (-95289318804301 : ℚ) / 1152921504606846976⟩, ⟨(47202814853315 : ℚ) / 576460752303423488, (111778838293799 : ℚ) / 1152921504606846976⟩], ![⟨(348855808001383 : ℚ) / 576460752303423488, (825266317390485 : ℚ) / 1152921504606846976⟩, ⟨(-566400277386607 : ℚ) / 576460752303423488, (-522550916260991 : ℚ) / 576460752303423488⟩, ⟨(72660142114693 : ℚ) / 1152921504606846976, (102441583809121 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.N0ReturnTrace.Q1.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
