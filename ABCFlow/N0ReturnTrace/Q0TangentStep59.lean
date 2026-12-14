/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState60
import ABCFlow.N0ReturnData.Q0TangentState59
import ABCFlow.N0ReturnTrace.Q0Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(605891574782299 : ℚ) / 1152921504606846976, (661170654611207 : ℚ) / 1152921504606846976⟩, ⟨(-1169853323933 : ℚ) / 2251799813685248, (-541571038058939 : ℚ) / 1152921504606846976⟩, ⟨(233603455846807 : ℚ) / 576460752303423488, (511000840355415 : ℚ) / 1152921504606846976⟩], ![⟨(3313568874580475 : ℚ) / 1152921504606846976, (1813472110085389 : ℚ) / 576460752303423488⟩, ⟨(-3715372615805321 : ℚ) / 1152921504606846976, (-1697006207644751 : ℚ) / 576460752303423488⟩, ⟨(163324656633355 : ℚ) / 72057594037927936, (2913278761454829 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.N0ReturnTrace.Q0.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
