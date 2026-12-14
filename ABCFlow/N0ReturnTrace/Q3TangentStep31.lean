/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState32
import ABCFlow.N0ReturnData.Q3TangentState31
import ABCFlow.N0ReturnTrace.Q3Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(1285788285527 : ℚ) / 144115188075855872, (2952718194647 : ℚ) / 288230376151711744⟩, ⟨(-4163278920739 : ℚ) / 1152921504606846976, (-1656796085675 : ℚ) / 576460752303423488⟩, ⟨(8021064235301 : ℚ) / 1152921504606846976, (1123737395285 : ℚ) / 144115188075855872⟩], ![⟨(22102291845419 : ℚ) / 1152921504606846976, (32280659710017 : ℚ) / 1152921504606846976⟩, ⟨(-774542233761717 : ℚ) / 1152921504606846976, (-380029488759039 : ℚ) / 576460752303423488⟩, ⟨(-693494853824801 : ℚ) / 1152921504606846976, (-21457872878433 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.N0ReturnTrace.Q3.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
