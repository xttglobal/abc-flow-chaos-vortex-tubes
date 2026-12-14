/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState102
import ABCFlow.N0ReturnData.Q2TangentState101
import ABCFlow.N0ReturnTrace.Q2Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-25516531134543 : ℚ) / 144115188075855872, (-87561746830907 : ℚ) / 576460752303423488⟩, ⟨(-243988149691069 : ℚ) / 288230376151711744, (-873952251476909 : ℚ) / 1152921504606846976⟩, ⟨(-1042981117416797 : ℚ) / 1152921504606846976, (-940151923951125 : ℚ) / 1152921504606846976⟩], ![⟨(-320326404051179 : ℚ) / 576460752303423488, (-261742694570357 : ℚ) / 576460752303423488⟩, ⟨(-3538017428152393 : ℚ) / 1152921504606846976, (-1577030461518533 : ℚ) / 576460752303423488⟩, ⟨(-3668413137056241 : ℚ) / 1152921504606846976, (-1643340955493917 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.N0ReturnTrace.Q2.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
