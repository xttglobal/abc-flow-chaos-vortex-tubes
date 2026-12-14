/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState27
import ABCFlow.N0ReturnData.Q1TangentState26
import ABCFlow.N0ReturnTrace.Q1Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(5314831900951 : ℚ) / 1152921504606846976, (6045847282307 : ℚ) / 1152921504606846976⟩, ⟨(-77449580467 : ℚ) / 72057594037927936, (-951958818737 : ℚ) / 1152921504606846976⟩, ⟨(4744491294573 : ℚ) / 1152921504606846976, (1312102394817 : ℚ) / 288230376151711744⟩], ![⟨(-9670641774809 : ℚ) / 576460752303423488, (-5733688969871 : ℚ) / 576460752303423488⟩, ⟨(-692828667697135 : ℚ) / 1152921504606846976, (-83595678825579 : ℚ) / 144115188075855872⟩, ⟨(-643917325762955 : ℚ) / 1152921504606846976, (-622756790876485 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.N0ReturnTrace.Q1.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
