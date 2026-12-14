/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState102
import ABCFlow.N0ReturnData.Q0TangentState101
import ABCFlow.N0ReturnTrace.Q0Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-203326642238987 : ℚ) / 1152921504606846976, (-174335080886051 : ℚ) / 1152921504606846976⟩, ⟨(-972472870842591 : ℚ) / 1152921504606846976, (-870670123544323 : ℚ) / 1152921504606846976⟩, ⟨(-519702535322331 : ℚ) / 576460752303423488, (-14636558088875 : ℚ) / 18014398509481984⟩], ![⟨(-631933323697435 : ℚ) / 1152921504606846976, (-257877641971263 : ℚ) / 576460752303423488⟩, ⟨(-1748795075412135 : ℚ) / 576460752303423488, (-1558687541805337 : ℚ) / 576460752303423488⟩, ⟨(-906519457836875 : ℚ) / 288230376151711744, (-1624002214490223 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.N0ReturnTrace.Q0.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
