/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState96
import ABCFlow.N0ReturnData.Q3TangentState95
import ABCFlow.N0ReturnTrace.Q3Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-244333915856463 : ℚ) / 1152921504606846976, (-26983579762843 : ℚ) / 144115188075855872⟩, ⟨(-1210214532237351 : ℚ) / 1152921504606846976, (-1135777180580371 : ℚ) / 1152921504606846976⟩, ⟨(-1251478818311903 : ℚ) / 1152921504606846976, (-586862296764233 : ℚ) / 576460752303423488⟩], ![⟨(-856755888639221 : ℚ) / 1152921504606846976, (-47858466382693 : ℚ) / 72057594037927936⟩, ⟨(-2198474598288837 : ℚ) / 576460752303423488, (-4110183312699627 : ℚ) / 1152921504606846976⟩, ⟨(-2203789354203179 : ℚ) / 576460752303423488, (-128147012464319 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.N0ReturnTrace.Q3.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
